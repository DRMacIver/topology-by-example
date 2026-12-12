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
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))
private noncomputable abbrev sp2 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp3 := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp4 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp5 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp6 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp7 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp8 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp9 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp12 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp13 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp16 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp18 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp19 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp20 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp21 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp22 := (ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp23 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp25 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp26 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp27 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp32 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp33 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp34 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp36 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp38 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp39 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp40 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp41 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp42 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp44 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp48 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp49 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp50 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp52 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp54 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp55 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp56 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp57 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp58 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp59 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp62 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp65 := OnePoint TopologyByExample.SequentialFan
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp67 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp68 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp36) :=
  propLogic54 _ _ _ Shared02.fact527 Shared00.fact1100 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact1 : ¬(T1Space (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1103 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1092 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T2Space (sp36)) :=
  propLogic39 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1085 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1106 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1099 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic39 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace (sp36) :=
  propLogic54 _ _ _ Shared02.fact511 Shared00.fact1075 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1073 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact18 : ¬(Finite (sp36)) :=
  propLogic39 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(Countable (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1084 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp36)) :=
  propLogic39 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp36)) :=
  propLogic39 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact22 : ¬(BaireSpace (sp36)) :=
  propLogic39 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact23 : T0Space (sp36) :=
  propLogic54 _ _ _ Shared02.fact530 Shared00.fact1102 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp34) :=
  propLogic32 _ _ _ Shared02.fact527 Shared01.fact857 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact25 : ¬(T1Space (sp34)) :=
  propLogic30 _ _ _ Shared01.fact859 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic30 _ _ _ Shared01.fact854 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact27 : ¬(T2Space (sp34)) :=
  propLogic27 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp34) :=
  propLogic32 _ _ _ Shared02.fact520 Shared01.fact851 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ _ Shared01.fact862 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ _ Shared01.fact856 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic27 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact36 : CompactSpace (sp34) :=
  propLogic32 _ _ _ Shared02.fact511 Shared01.fact844 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic30 _ _ _ Shared01.fact842 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact42 : ¬(Finite (sp34)) :=
  propLogic27 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact43 : ¬(Countable (sp34)) :=
  propLogic30 _ _ _ Shared01.fact850 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp34)) :=
  propLogic27 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp34)) :=
  propLogic27 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(BaireSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : T0Space (sp34) :=
  propLogic32 _ _ _ Shared02.fact530 Shared01.fact858 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact527 Shared02.fact233 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact49 : T1Space (sp37) :=
  propLogic32 _ _ _ Shared02.fact519 Shared02.fact713 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic30 _ _ _ Shared02.fact709 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact51 : ¬(T2Space (sp37)) :=
  propLogic27 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact52 : TopologyByExample.DSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact520 Shared02.fact199 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic30 _ _ _ Shared02.fact245 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic30 _ _ _ Shared02.fact227 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic27 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact60 : CompactSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact511 Shared02.fact705 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact61 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact62 : ¬(PrespectralSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic30 _ _ _ Shared02.fact165 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact66 : ¬(Finite (sp37)) :=
  propLogic27 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact67 : ¬(Countable (sp37)) :=
  propLogic30 _ _ _ Shared02.fact707 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact68 : ¬(FirstCountableTopology (sp37)) :=
  propLogic27 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact69 : ¬(SecondCountableTopology (sp37)) :=
  propLogic27 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : ¬(BaireSpace (sp37)) :=
  propLogic27 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T0Space (sp37) :=
  propLogic32 _ _ _ Shared02.fact530 Shared02.fact240 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic27 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact73 : ¬(T1Space (sp23)) :=
  propLogic27 _ _ _ Shared03.fact928 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact795 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact75 : ¬(T2Space (sp23)) :=
  propLogic30 _ _ _ Shared02.fact803 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact76 : TopologyByExample.DSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact922 Shared02.fact792 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact77 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact921 Shared02.fact804 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact78 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic106 _ _ _ _ _ _ _ _ _ _ Shared02.fact506 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact79 : TopologyByExample.SoberSpace (sp55) :=
  propLogic6 _ _ _ fact78 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact80 : TopologyByExample.SoberSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact920 fact79 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact81 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic30 _ _ _ Shared02.fact783 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact82 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact798 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact784 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact786 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact85 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact86 : CompactSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact914 Shared02.fact788 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact87 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact796 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact88 : ¬(PrespectralSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact789 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact89 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact787 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact90 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact797 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact805 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact92 : ¬(Finite (sp23)) :=
  propLogic30 _ _ _ Shared02.fact793 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact93 : ¬(Countable (sp23)) :=
  propLogic30 _ _ _ Shared02.fact791 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact94 : ¬(FirstCountableTopology (sp23)) :=
  propLogic30 _ _ _ Shared02.fact794 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact95 : ¬(SecondCountableTopology (sp23)) :=
  propLogic30 _ _ _ Shared02.fact799 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact96 : ¬(BaireSpace (sp23)) :=
  propLogic30 _ _ _ Shared02.fact785 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact97 : T0Space (sp23) :=
  propLogic32 _ _ _ Shared03.fact919 Shared02.fact801 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact98 : TopologyByExample.TDSpace (sp29) :=
  propLogic33 _ _ Shared02.fact800 («conditional_rule.open-extension-t-d» (X := (sp55)))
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
private theorem condition101 : Nonempty (sp55) := by
  have h202 : Nonempty (OnePoint ℚ) := condition99
  let : Nonempty (OnePoint ℚ) := h202
  have h204 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h204
  have h200 : Nonempty (sp55) := inferInstance
  exact h200
private theorem fact102 : ¬(T1Space (sp29)) :=
  have _h205 : Nonempty (sp55) := condition101
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h208 : Nonempty (sp55) := condition101
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact104 : ¬(T2Space (sp29)) :=
  have _h211 : Nonempty (sp55) := condition101
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact105 : TopologyByExample.DSpace (sp29) :=
  propLogic33 _ _ Shared02.fact792 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic33 _ _ Shared02.fact804 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact107 : TopologyByExample.SoberSpace (sp29) :=
  propLogic33 _ _ fact79 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ Shared02.fact783 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic31 _ _ Shared02.fact798 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact784 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact786 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact790 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact113 : CompactSpace (sp29) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact114 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact796 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact115 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact789 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact116 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact787 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact797 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h240 : Nonempty (sp55) := condition101
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact119 : ¬(Finite (sp29)) :=
  propLogic31 _ _ Shared02.fact793 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact120 : ¬(Countable (sp29)) :=
  propLogic31 _ _ Shared02.fact791 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact121 : ¬(FirstCountableTopology (sp29)) :=
  propLogic31 _ _ Shared02.fact794 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact122 : ¬(SecondCountableTopology (sp29)) :=
  propLogic31 _ _ Shared02.fact799 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact123 : ¬(BaireSpace (sp29)) :=
  propLogic31 _ _ Shared02.fact785 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact124 : T0Space (sp29) :=
  propLogic33 _ _ Shared02.fact801 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact826 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(T2Space (sp22)) :=
  propLogic30 _ _ _ Shared03.fact835 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact836 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact831 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact129 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact133 : ¬(CompactSpace (sp22)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact134 : LocallyCompactSpace (sp22) :=
  propLogic32 _ _ _ Shared01.fact667 Shared03.fact827 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact135 : ¬(PrespectralSpace (sp22)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact819 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(Finite (sp22)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact140 : ¬(Countable (sp22)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(FirstCountableTopology (sp22)) :=
  propLogic30 _ _ _ Shared03.fact825 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact142 : ¬(SecondCountableTopology (sp22)) :=
  propLogic30 _ _ _ Shared03.fact830 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : ¬(BaireSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact817 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact144 : TopologyByExample.TDSpace (sp18) :=
  propLogic53 _ _ _ Shared03.fact420 Shared03.fact510 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact145 : TopologyByExample.TDSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1158 fact144 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact146 : T1Space (sp18) :=
  propLogic53 _ _ _ Shared03.fact410 Shared03.fact448 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact147 : T1Space (sp12) :=
  propLogic32 _ _ _ Shared01.fact678 fact146 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact148 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic30 _ _ _ fact148 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact150 : ¬(T2Space (sp18)) :=
  propLogic34 _ _ _ Shared00.fact502 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact151 : ¬(T2Space (sp12)) :=
  propLogic30 _ _ _ fact150 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact152 : TopologyByExample.DSpace (sp18) :=
  propLogic53 _ _ _ Shared03.fact411 Shared03.fact485 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact153 : TopologyByExample.DSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1155 fact152 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact154 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic53 _ _ _ Shared03.fact424 Shared03.fact481 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic32 _ _ _ Shared01.fact679 fact154 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact507 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ _ fact156 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact160 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact482 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic30 _ _ _ fact162 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact164 : ¬(CompactSpace (sp12)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact165 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact453 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic30 _ _ _ fact165 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact167 : ¬(PrespectralSpace (sp12)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact168 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic53 _ _ _ Shared03.fact400 Shared03.fact471 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic32 _ _ _ Shared01.fact652 fact168 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact170 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact171 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact172 : ¬(Finite (sp12)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact173 : ¬(Countable (sp12)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact174 : ¬(FirstCountableTopology (sp18)) :=
  propLogic34 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact175 : ¬(FirstCountableTopology (sp12)) :=
  propLogic30 _ _ _ fact174 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact176 : ¬(SecondCountableTopology (sp18)) :=
  propLogic34 _ _ _ Shared03.fact513 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact177 : ¬(SecondCountableTopology (sp12)) :=
  propLogic30 _ _ _ fact176 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact178 : ¬(BaireSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact466 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact179 : ¬(BaireSpace (sp12)) :=
  propLogic30 _ _ _ fact178 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact180 : T0Space (sp18) :=
  propLogic53 _ _ _ Shared03.fact422 Shared03.fact506 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact181 : T0Space (sp12) :=
  propLogic32 _ _ _ Shared03.fact1161 fact180 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp18)))
private theorem fact182 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared02.fact527 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact183 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact678 Shared02.fact519 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact184 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ Shared02.fact506 Shared01.fact421 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact185 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact651 fact184 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact186 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact187 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared02.fact520 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact188 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact679 Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact189 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact674 fact78 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact190 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact191 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact192 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact193 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact194 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact195 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact196 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact197 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact198 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared02.fact506 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact199 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact652 fact198 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact200 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact201 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact202 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact203 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact204 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact205 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact206 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact207 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared02.fact530 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact208 : TopologyByExample.TDSpace (sp47) :=
  propLogic53 _ _ _ Shared02.fact527 Shared02.fact275 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact209 : ¬(T1Space (sp47)) :=
  propLogic34 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact649 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact211 : ¬(T2Space (sp47)) :=
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact212 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact640 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact213 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact214 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact655 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic29 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact642 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact220 : CompactSpace (sp47) :=
  propLogic53 _ _ _ Shared02.fact511 Shared03.fact630 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact221 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact222 : ¬(PrespectralSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic53 _ _ _ fact198 Shared02.fact254 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact669 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact226 : ¬(Finite (sp47)) :=
  propLogic34 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact227 : ¬(Countable (sp47)) :=
  propLogic34 _ _ _ Shared03.fact638 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact228 : ¬(FirstCountableTopology (sp47)) :=
  propLogic29 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact229 : ¬(SecondCountableTopology (sp47)) :=
  propLogic34 _ _ _ Shared03.fact653 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact230 : ¬(BaireSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact231 : T0Space (sp47) :=
  propLogic53 _ _ _ Shared02.fact530 Shared03.fact647 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact232 : TopologyByExample.TDSpace (sp69) :=
  propLogic54 _ _ _ Shared02.fact527 Shared03.fact721 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact233 : T1Space (sp69) :=
  propLogic54 _ _ _ Shared02.fact519 Shared03.fact688 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact718 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact235 : ¬(T2Space (sp69)) :=
  propLogic37 _ _ _ Shared03.fact732 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact236 : TopologyByExample.DSpace (sp69) :=
  propLogic54 _ _ _ Shared02.fact520 Shared03.fact689 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact237 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact690 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact238 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact691 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact239 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic37 _ _ _ Shared03.fact685 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact722 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact693 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact242 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact692 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact243 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact244 : CompactSpace (sp69) :=
  propLogic54 _ _ _ Shared02.fact511 Shared03.fact701 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact245 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact246 : ¬(PrespectralSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact247 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic54 _ _ _ fact198 Shared01.fact392 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact736 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact250 : ¬(Finite (sp69)) :=
  propLogic37 _ _ _ Shared03.fact715 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact251 : ¬(Countable (sp69)) :=
  propLogic37 _ _ _ Shared03.fact711 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact252 : ¬(FirstCountableTopology (sp69)) :=
  propLogic37 _ _ _ Shared03.fact684 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact253 : ¬(SecondCountableTopology (sp69)) :=
  propLogic37 _ _ _ Shared03.fact714 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact254 : ¬(BaireSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact255 : T0Space (sp69) :=
  propLogic54 _ _ _ Shared02.fact530 Shared03.fact728 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact256 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact257 : ¬(T1Space (sp60)) :=
  propLogic39 _ _ _ Shared03.fact928 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact258 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact259 : ¬(T2Space (sp60)) :=
  propLogic37 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact260 : TopologyByExample.DSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact922 Shared02.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact261 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact921 Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact262 : TopologyByExample.SoberSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact920 fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact263 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic37 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact265 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact266 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact267 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact268 : CompactSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact914 Shared02.fact511 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact269 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact270 : ¬(PrespectralSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact271 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact913 fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact272 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact274 : ¬(Finite (sp60)) :=
  propLogic37 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact275 : ¬(Countable (sp60)) :=
  propLogic39 _ _ _ Shared03.fact918 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact276 : ¬(FirstCountableTopology (sp60)) :=
  propLogic37 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact277 : ¬(SecondCountableTopology (sp60)) :=
  propLogic37 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact278 : ¬(BaireSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact279 : T0Space (sp60) :=
  propLogic54 _ _ _ Shared03.fact919 Shared02.fact530 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact280 : TopologyByExample.TDSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared03.fact442 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact281 : ¬(T1Space (sp27)) :=
  propLogic37 _ _ _ Shared03.fact444 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact437 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact283 : ¬(T2Space (sp27)) :=
  propLogic37 _ _ _ Shared03.fact445 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact284 : TopologyByExample.DSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared03.fact434 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact285 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact446 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact286 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact441 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact287 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic37 _ _ _ Shared03.fact426 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact288 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact439 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact427 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact290 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact429 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact291 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared03.fact432 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact292 : ¬(CompactSpace (sp27)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact293 : LocallyCompactSpace (sp27) :=
  propLogic54 _ _ _ Shared01.fact667 Shared03.fact438 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact294 : ¬(PrespectralSpace (sp27)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact295 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic54 _ _ _ Shared01.fact652 Shared03.fact430 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact447 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact298 : ¬(Finite (sp27)) :=
  propLogic37 _ _ _ Shared03.fact435 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact299 : ¬(Countable (sp27)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact300 : ¬(FirstCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared03.fact436 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact301 : ¬(SecondCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared03.fact440 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact302 : ¬(BaireSpace (sp27)) :=
  propLogic37 _ _ _ Shared03.fact428 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact303 : T0Space (sp27) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact443 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact304 : TopologyByExample.TDSpace (sp54) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact305 : T1Space (sp54) :=
  propLogic54 _ _ _ Shared01.fact678 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact306 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact307 : ¬(T2Space (sp54)) :=
  propLogic37 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact308 : TopologyByExample.DSpace (sp54) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact309 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact310 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact311 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic37 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact312 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact313 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact314 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact315 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact316 : ¬(CompactSpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact317 : LocallyCompactSpace (sp54) :=
  propLogic54 _ _ _ Shared01.fact667 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact318 : ¬(PrespectralSpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact319 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic54 _ _ _ Shared01.fact652 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact320 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact322 : ¬(Finite (sp54)) :=
  propLogic37 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact323 : ¬(Countable (sp54)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact324 : ¬(FirstCountableTopology (sp54)) :=
  propLogic37 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact325 : ¬(SecondCountableTopology (sp54)) :=
  propLogic37 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact326 : ¬(BaireSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact327 : T0Space (sp54) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact328 : TopologyByExample.TDSpace (sp28) :=
  propLogic33 _ _ fact304 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition329 : Nonempty ℝ := by
  have h665 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition330 : Nonempty (ℝ × ℝ) := by
  have h666 : Nonempty ℝ := condition329
  let : Nonempty ℝ := h666
  have h667 : Nonempty ℝ := condition329
  let : Nonempty ℝ := h667
  have h664 : Nonempty (ℝ × ℝ) := inferInstance
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition331 : Nonempty (sp54) := by
  have h668 : Nonempty (ℝ × ℝ) := condition330
  let : Nonempty (ℝ × ℝ) := h668
  have h663 : Nonempty (sp54) := inferInstance
  exact h663
private theorem fact332 : ¬(T1Space (sp28)) :=
  have _h669 : Nonempty (sp54) := condition331
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact333 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h672 : Nonempty (sp54) := condition331
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact334 : ¬(T2Space (sp28)) :=
  have _h675 : Nonempty (sp54) := condition331
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact335 : TopologyByExample.DSpace (sp28) :=
  propLogic33 _ _ fact308 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact336 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic31 _ _ fact309 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact337 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic31 _ _ fact310 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact338 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic31 _ _ fact311 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact339 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic31 _ _ fact312 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact340 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic31 _ _ fact313 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact341 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic31 _ _ fact314 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact342 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic33 _ _ fact315 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact343 : CompactSpace (sp28) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact344 : LocallyCompactSpace (sp28) :=
  propLogic33 _ _ fact317 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact345 : ¬(PrespectralSpace (sp28)) :=
  propLogic31 _ _ fact318 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact346 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic33 _ _ fact319 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact347 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic31 _ _ fact320 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h704 : Nonempty (sp54) := condition331
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact349 : ¬(Finite (sp28)) :=
  propLogic31 _ _ fact322 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact350 : ¬(Countable (sp28)) :=
  propLogic31 _ _ fact323 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact351 : ¬(FirstCountableTopology (sp28)) :=
  propLogic31 _ _ fact324 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact352 : ¬(SecondCountableTopology (sp28)) :=
  propLogic31 _ _ fact325 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact353 : ¬(BaireSpace (sp28)) :=
  propLogic31 _ _ fact326 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact354 : T0Space (sp28) :=
  propLogic33 _ _ fact327 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact355 : TopologyByExample.TDSpace (sp30) :=
  propLogic54 _ _ _ Shared02.fact527 Shared03.fact897 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact356 : ¬(T1Space (sp30)) :=
  propLogic37 _ _ _ Shared03.fact900 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact886 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact358 : ¬(T2Space (sp30)) :=
  propLogic39 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact879 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact903 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact361 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact896 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic39 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact365 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : CompactSpace (sp30) :=
  propLogic54 _ _ _ Shared02.fact511 Shared03.fact869 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(PrespectralSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact867 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(Finite (sp30)) :=
  propLogic39 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : Countable (sp30) :=
  propLogic54 _ _ _ Shared02.fact496 Shared03.fact878 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(FirstCountableTopology (sp30)) :=
  propLogic39 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(SecondCountableTopology (sp30)) :=
  propLogic39 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(BaireSpace (sp30)) :=
  propLogic39 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : T0Space (sp30) :=
  propLogic54 _ _ _ Shared02.fact530 Shared03.fact899 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : TopologyByExample.TDSpace (sp33) :=
  propLogic32 _ _ _ Shared02.fact527 Shared01.fact834 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact380 : ¬(T1Space (sp33)) :=
  propLogic30 _ _ _ Shared01.fact837 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact381 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact827 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact382 : ¬(T2Space (sp33)) :=
  propLogic27 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact383 : TopologyByExample.DSpace (sp33) :=
  propLogic32 _ _ _ Shared02.fact520 Shared01.fact824 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact384 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact839 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact385 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact833 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact386 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic27 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact387 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact388 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact389 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact390 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact391 : CompactSpace (sp33) :=
  propLogic32 _ _ _ Shared02.fact511 Shared01.fact821 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact392 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact393 : ¬(PrespectralSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact394 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact820 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact395 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact397 : ¬(Finite (sp33)) :=
  propLogic27 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact398 : Countable (sp33) :=
  propLogic32 _ _ _ Shared02.fact496 Shared01.fact823 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact399 : ¬(FirstCountableTopology (sp33)) :=
  propLogic27 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact400 : ¬(SecondCountableTopology (sp33)) :=
  propLogic27 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact401 : ¬(BaireSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact402 : T0Space (sp33) :=
  propLogic32 _ _ _ Shared02.fact530 Shared01.fact835 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact403 : TopologyByExample.TDSpace (sp19) :=
  propLogic54 _ _ _ Shared02.fact527 Shared02.fact876 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact404 : T1Space (sp19) :=
  propLogic54 _ _ _ Shared02.fact519 Shared02.fact879 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact405 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic37 _ _ _ Shared02.fact868 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact406 : ¬(T2Space (sp19)) :=
  propLogic39 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact407 : TopologyByExample.DSpace (sp19) :=
  propLogic54 _ _ _ Shared02.fact520 Shared02.fact865 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact408 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic37 _ _ _ Shared02.fact881 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact409 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic37 _ _ _ Shared02.fact874 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact410 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic39 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact411 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact412 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact413 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact414 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact415 : CompactSpace (sp19) :=
  propLogic54 _ _ _ Shared02.fact511 Shared02.fact853 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact416 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact417 : ¬(PrespectralSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact418 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic37 _ _ _ Shared02.fact851 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact419 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact420 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact421 : ¬(Finite (sp19)) :=
  propLogic39 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact422 : Countable (sp19) :=
  propLogic54 _ _ _ Shared02.fact496 Shared02.fact862 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact423 : ¬(FirstCountableTopology (sp19)) :=
  propLogic39 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact424 : ¬(SecondCountableTopology (sp19)) :=
  propLogic39 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact425 : ¬(BaireSpace (sp19)) :=
  propLogic39 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact426 : T0Space (sp19) :=
  propLogic54 _ _ _ Shared02.fact530 Shared02.fact878 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact427 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic27 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact428 : ¬(T1Space (sp20)) :=
  propLogic27 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact429 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic27 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact430 : ¬(T2Space (sp20)) :=
  propLogic27 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact431 : TopologyByExample.DSpace (sp50) :=
  propLogic6 _ _ _ Shared02.fact520 Shared02.fact405 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact432 : TopologyByExample.DSpace (sp20) :=
  propLogic32 _ _ _ Shared03.fact358 fact431 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact433 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic6 _ _ _ Shared02.fact532 Shared02.fact417 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact434 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic32 _ _ _ Shared03.fact360 fact433 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact435 : TopologyByExample.SoberSpace (sp50) :=
  propLogic6 _ _ _ fact78 Shared02.fact411 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact436 : TopologyByExample.SoberSpace (sp20) :=
  propLogic32 _ _ _ Shared03.fact359 fact435 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic27 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition438 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h887
private theorem fact439 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h886 : Nonempty (OnePoint ℚ) := condition99
  have _h888 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic35 _ _ _ _ _ Shared02.fact528 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact440 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic30 _ _ _ fact439 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact441 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h893 : Nonempty (OnePoint ℚ) := condition99
  have _h894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ Shared02.fact499 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact442 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic30 _ _ _ fact441 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact443 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h899 : Nonempty (OnePoint ℚ) := condition99
  have _h900 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ Shared02.fact498 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic30 _ _ _ fact443 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact445 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h905 : Nonempty (OnePoint ℚ) := condition99
  have _h906 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ Shared02.fact518 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact446 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic30 _ _ _ fact445 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact447 : CompactSpace (sp50) :=
  propLogic6 _ _ _ Shared02.fact511 Shared02.fact400 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact448 : CompactSpace (sp20) :=
  propLogic32 _ _ _ Shared03.fact113 fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact449 : ¬(LocallyCompactSpace (sp50)) :=
  have _h915 : Nonempty (OnePoint ℚ) := condition99
  have _h916 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic58 _ _ _ Shared02.fact512 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact450 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic30 _ _ _ fact449 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact451 : ¬(PrespectralSpace (sp50)) :=
  have _h921 : Nonempty (OnePoint ℚ) := condition99
  have _h922 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ Shared02.fact513 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact452 : ¬(PrespectralSpace (sp20)) :=
  propLogic30 _ _ _ fact451 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact453 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h927 : Nonempty (OnePoint ℚ) := condition99
  have _h928 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic64 _ _ _ _ _ Shared02.fact399 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact454 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic30 _ _ _ fact453 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact455 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h933 : Nonempty (OnePoint ℚ) := condition99
  have _h934 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact409 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact456 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic30 _ _ _ fact455 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact457 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic27 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact458 : ¬(Finite (sp20)) :=
  propLogic27 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact459 : Countable (sp50) :=
  propLogic6 _ _ _ Shared02.fact496 Shared02.fact404 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact460 : Countable (sp20) :=
  propLogic32 _ _ _ Shared03.fact135 fact459 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact461 : ¬(FirstCountableTopology (sp50)) :=
  have _h947 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic16 _ _ Shared02.fact494 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact462 : ¬(FirstCountableTopology (sp20)) :=
  propLogic30 _ _ _ fact461 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact463 : ¬(SecondCountableTopology (sp50)) :=
  have _h952 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic16 _ _ Shared02.fact497 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact464 : ¬(SecondCountableTopology (sp20)) :=
  propLogic30 _ _ _ fact463 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact465 : ¬(BaireSpace (sp50)) :=
  have _h957 : Nonempty (OnePoint ℚ) := condition99
  have _h958 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic57 _ _ _ _ _ _ _ Shared02.fact510 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact466 : ¬(BaireSpace (sp20)) :=
  propLogic30 _ _ _ fact465 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact467 : T0Space (sp50) :=
  propLogic6 _ _ _ Shared02.fact530 Shared02.fact412 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact468 : T0Space (sp20) :=
  propLogic32 _ _ _ Shared03.fact177 fact467 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact469 : TopologyByExample.TDSpace (sp50) :=
  propLogic6 _ _ _ Shared02.fact527 Shared02.fact413 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact470 : ¬(T1Space (sp50)) :=
  have _h968 : Nonempty (OnePoint ℚ) := condition99
  have _h969 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact414 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h972 : Nonempty (OnePoint ℚ) := condition99
  have _h973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic99 _ _ _ Shared02.fact408 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact472 : ¬(T2Space (sp50)) :=
  have _h976 : Nonempty (OnePoint ℚ) := condition99
  have _h977 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact415 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact473 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h980 : Nonempty (OnePoint ℚ) := condition99
  have _h981 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ Shared02.fact495 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact474 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h984 : Nonempty (OnePoint ℚ) := condition99
  have _h985 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact418 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact475 : ¬(Finite (sp50)) :=
  have _h988 : Nonempty (OnePoint ℚ) := condition99
  have _h989 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact406 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact476 : TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic53 _ _ _ fact78 Shared02.fact891 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic34 _ _ _ Shared03.fact451 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact478 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact511 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact455 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact454 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact481 : ¬(CompactSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact462 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact482 : ¬(PrespectralSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact474 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact483 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic34 _ _ _ Shared03.fact504 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic34 _ _ _ Shared00.fact504 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact485 : ¬(Finite (sp18)) :=
  propLogic34 _ _ _ Shared03.fact487 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact486 : Countable (sp18) :=
  propLogic53 _ _ _ Shared03.fact409 Shared03.fact458 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact487 : TopologyByExample.TDSpace (sp62) :=
  propLogic54 _ _ _ Shared02.fact893 Shared03.fact420 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp67)))
private theorem fact488 : T1Space (sp62) :=
  propLogic54 _ _ _ Shared02.fact514 Shared03.fact410 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp67)))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact490 : ¬(T2Space (sp62)) :=
  propLogic37 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp67)))
private theorem fact491 : TopologyByExample.DSpace (sp62) :=
  propLogic54 _ _ _ Shared02.fact887 Shared03.fact411 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact492 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic54 _ _ _ Shared02.fact901 Shared03.fact424 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp67)))
private theorem fact493 : TopologyByExample.SoberSpace (sp62) :=
  propLogic54 _ _ _ Shared02.fact516 Shared03.fact419 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp67)))
private theorem fact494 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic2 _ _ Shared03.fact415 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp67)))
private theorem fact495 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic37 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp67)))
private theorem fact496 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic7 _ _ _ Shared03.fact420 fact494 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp67)))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic37 _ _ _ fact496 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp67)))
private theorem fact498 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic5 _ _ _ Shared03.fact409 Shared03.fact418 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp67)))
private theorem fact499 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp67)))
private theorem fact500 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic37 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact501 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic37 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact502 : TopologyByExample.SoberSpace TopologyByExample.ArensFort :=
  propLogic1 _ _ Shared03.fact399 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensFort)))
private theorem fact503 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ Shared03.fact406 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact504 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensFort) :=
  propLogic26 _ _ _ fact502 fact503 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic81 _ _ _ _ fact504 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact506 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic37 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp67)))
private theorem fact507 : ¬(CompactSpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact524 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp67)))
private theorem fact508 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ fact503 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact509 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic37 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp67)))
private theorem fact510 : ¬(PrespectralSpace (sp67)) :=
  propLogic2 _ _ fact508 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp67)))
private theorem fact511 : ¬(PrespectralSpace (sp62)) :=
  propLogic37 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp67)))
private theorem fact512 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic54 _ _ _ Shared00.fact1139 Shared03.fact400 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp67)))
private theorem fact513 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ Shared03.fact406 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact514 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic18 _ _ fact513 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic16 _ _ fact514 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic37 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp67)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp67)))
private theorem fact518 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic3 _ _ _ Shared03.fact402 Shared03.fact405 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact519 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic18 _ _ fact518 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact520 : ¬(Finite (sp67)) :=
  propLogic15 _ _ fact519 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact521 : ¬(Finite (sp62)) :=
  propLogic37 _ _ _ fact520 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp67)))
private theorem fact522 : Countable (sp62) :=
  propLogic54 _ _ _ Shared02.fact503 Shared03.fact409 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp67)))
private theorem fact523 : ¬(FirstCountableTopology (sp62)) :=
  propLogic37 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp67)))
private theorem fact524 : ¬(SecondCountableTopology (sp62)) :=
  propLogic37 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp67)))
private theorem fact525 : ¬(BaireSpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact509 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp67)))
private theorem fact526 : T0Space (sp62) :=
  propLogic54 _ _ _ Shared02.fact529 Shared03.fact422 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp67)))
private theorem fact527 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact893 Shared02.fact527 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact528 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact514 Shared02.fact519 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact529 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact900 fact184 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact530 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact531 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact531 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact887 Shared02.fact520 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact532 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact901 Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact533 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact516 fact78 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact534 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact535 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact536 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact537 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact538 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact539 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic39 _ _ _ Shared02.fact524 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact540 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact541 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact542 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared00.fact1139 fact198 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact543 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact544 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact533 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact545 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact523 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact546 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact503 Shared02.fact496 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact547 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact548 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact549 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact550 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact529 Shared02.fact530 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact551 : TopologyByExample.TDSpace (sp59) :=
  propLogic53 _ _ _ Shared02.fact527 Shared03.fact726 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact552 : ¬(T1Space (sp59)) :=
  propLogic34 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact554 : ¬(T2Space (sp59)) :=
  propLogic34 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact555 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic29 _ _ _ Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact559 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact563 : CompactSpace (sp59) :=
  propLogic53 _ _ _ Shared02.fact511 Shared03.fact116 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact564 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact565 : ¬(PrespectralSpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic53 _ _ _ fact198 Shared02.fact376 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact569 : ¬(Finite (sp59)) :=
  propLogic34 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact570 : Countable (sp59) :=
  propLogic53 _ _ _ Shared02.fact496 Shared03.fact137 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact571 : ¬(FirstCountableTopology (sp59)) :=
  propLogic29 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact572 : ¬(SecondCountableTopology (sp59)) :=
  propLogic29 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact573 : ¬(BaireSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact574 : T0Space (sp59) :=
  propLogic53 _ _ _ Shared02.fact530 Shared03.fact179 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact575 : TopologyByExample.TDSpace (sp68) :=
  propLogic54 _ _ _ Shared02.fact527 Shared03.fact561 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact576 : TopologyByExample.TDSpace (sp46) :=
  propLogic33 _ _ fact575 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition577 : Nonempty (sp68) := by
  have h1195 : Nonempty (OnePoint ℚ) := condition99
  let : Nonempty (OnePoint ℚ) := h1195
  have h1194 : Nonempty (sp68) := inferInstance
  exact h1194
private theorem fact578 : ¬(T1Space (sp46)) :=
  have _h1196 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact579 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1199 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact580 : ¬(T2Space (sp46)) :=
  have _h1202 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact581 : TopologyByExample.DSpace (sp68) :=
  propLogic54 _ _ _ Shared02.fact520 Shared03.fact540 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact582 : TopologyByExample.DSpace (sp46) :=
  propLogic33 _ _ fact581 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact583 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact557 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact584 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic31 _ _ fact583 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact585 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact586 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic31 _ _ fact585 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact587 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic37 _ _ _ Shared03.fact1077 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact588 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic31 _ _ fact587 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact589 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact1078 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact590 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic31 _ _ fact589 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact591 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact1050 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact592 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic31 _ _ fact591 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact593 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact1049 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact594 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic31 _ _ fact593 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact595 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic39 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact596 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic31 _ _ fact595 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact597 : CompactSpace (sp46) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact598 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic39 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact599 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic31 _ _ fact598 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact600 : ¬(PrespectralSpace (sp68)) :=
  propLogic39 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact601 : ¬(PrespectralSpace (sp46)) :=
  propLogic31 _ _ fact600 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact602 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic54 _ _ _ fact198 Shared02.fact295 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact603 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic33 _ _ fact602 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic39 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact605 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic31 _ _ fact604 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact606 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1255 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact607 : ¬(Finite (sp68)) :=
  propLogic37 _ _ _ Shared02.fact309 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact608 : ¬(Finite (sp46)) :=
  propLogic31 _ _ fact607 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact609 : Countable (sp68) :=
  propLogic54 _ _ _ Shared02.fact496 Shared03.fact527 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact610 : Countable (sp46) :=
  propLogic33 _ _ fact609 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact611 : ¬(FirstCountableTopology (sp68)) :=
  propLogic39 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact612 : ¬(FirstCountableTopology (sp46)) :=
  propLogic31 _ _ fact611 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact613 : ¬(SecondCountableTopology (sp68)) :=
  propLogic39 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact614 : ¬(SecondCountableTopology (sp46)) :=
  propLogic31 _ _ fact613 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact615 : ¬(BaireSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact531 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact616 : ¬(BaireSpace (sp46)) :=
  propLogic31 _ _ fact615 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact617 : T0Space (sp68) :=
  propLogic54 _ _ _ Shared02.fact530 Shared03.fact564 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : T0Space (sp46) :=
  propLogic33 _ _ fact617 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact619 : T1Space (sp68) :=
  propLogic54 _ _ _ Shared02.fact519 Shared03.fact528 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic37 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : ¬(T2Space (sp68)) :=
  propLogic37 _ _ _ Shared02.fact316 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : CompactSpace (sp68) :=
  propLogic54 _ _ _ Shared02.fact511 Shared03.fact671 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic37 _ _ _ Shared02.fact318 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic39 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact625 : ¬(T1Space (sp58)) :=
  propLogic39 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic39 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact627 : ¬(T2Space (sp58)) :=
  propLogic39 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact628 : TopologyByExample.DSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact358 Shared02.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact629 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact360 Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact630 : TopologyByExample.SoberSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact359 fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact631 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic39 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact632 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact528 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact499 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact498 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact635 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact636 : CompactSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact113 Shared02.fact511 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact637 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact638 : ¬(PrespectralSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact513 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact639 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact362 fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact526 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic39 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact642 : ¬(Finite (sp58)) :=
  propLogic39 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact643 : Countable (sp58) :=
  propLogic54 _ _ _ Shared03.fact135 Shared02.fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact644 : ¬(FirstCountableTopology (sp58)) :=
  propLogic37 _ _ _ Shared02.fact494 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact645 : ¬(SecondCountableTopology (sp58)) :=
  propLogic37 _ _ _ Shared02.fact497 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact646 : ¬(BaireSpace (sp58)) :=
  propLogic37 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact647 : T0Space (sp58) :=
  propLogic54 _ _ _ Shared03.fact177 Shared02.fact530 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact648 : TopologyByExample.TDSpace (sp63) :=
  propLogic33 _ _ Shared02.fact527 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact649 : ¬(T1Space (sp63)) :=
  have _h1342 : Nonempty (OnePoint ℚ) := condition99
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact650 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1345 : Nonempty (OnePoint ℚ) := condition99
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact651 : ¬(T2Space (sp63)) :=
  have _h1348 : Nonempty (OnePoint ℚ) := condition99
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact652 : TopologyByExample.DSpace (sp63) :=
  propLogic33 _ _ Shared02.fact520 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact653 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic33 _ _ Shared02.fact532 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact654 : TopologyByExample.SoberSpace (sp63) :=
  propLogic33 _ _ fact78 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact655 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic31 _ _ Shared02.fact495 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact656 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic31 _ _ Shared02.fact528 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic31 _ _ Shared02.fact499 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic31 _ _ Shared02.fact498 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact659 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic31 _ _ Shared02.fact518 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact660 : CompactSpace (sp63) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact661 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic31 _ _ Shared02.fact512 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact662 : ¬(PrespectralSpace (sp63)) :=
  propLogic31 _ _ Shared02.fact513 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact663 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic33 _ _ fact198 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic31 _ _ Shared02.fact526 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1377 : Nonempty (OnePoint ℚ) := condition99
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact666 : ¬(Finite (sp63)) :=
  propLogic31 _ _ Shared02.fact523 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact667 : Countable (sp63) :=
  propLogic33 _ _ Shared02.fact496 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact668 : ¬(FirstCountableTopology (sp63)) :=
  propLogic31 _ _ Shared02.fact494 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact669 : ¬(SecondCountableTopology (sp63)) :=
  propLogic31 _ _ Shared02.fact497 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact670 : ¬(BaireSpace (sp63)) :=
  propLogic31 _ _ Shared02.fact510 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact671 : T0Space (sp63) :=
  propLogic33 _ _ Shared02.fact530 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact672 : TopologyByExample.TDSpace (sp56) :=
  propLogic54 _ _ _ Shared02.fact527 Shared03.fact420 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact673 : T1Space (sp56) :=
  propLogic54 _ _ _ Shared02.fact519 Shared03.fact410 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic37 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact675 : ¬(T2Space (sp56)) :=
  propLogic37 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact676 : TopologyByExample.DSpace (sp56) :=
  propLogic54 _ _ _ Shared02.fact520 Shared03.fact411 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact677 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic54 _ _ _ Shared02.fact532 Shared03.fact424 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact678 : TopologyByExample.SoberSpace (sp56) :=
  propLogic54 _ _ _ fact78 Shared03.fact419 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact679 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic37 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic37 _ _ _ fact496 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic37 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic37 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact683 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic37 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact684 : CompactSpace (sp56) :=
  propLogic54 _ _ _ Shared02.fact511 Shared03.fact401 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact685 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic37 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact686 : ¬(PrespectralSpace (sp56)) :=
  propLogic37 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact687 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic54 _ _ _ fact198 Shared03.fact400 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic37 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic37 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact690 : ¬(Finite (sp56)) :=
  propLogic37 _ _ _ fact520 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact691 : Countable (sp56) :=
  propLogic54 _ _ _ Shared02.fact496 Shared03.fact409 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact692 : ¬(FirstCountableTopology (sp56)) :=
  propLogic37 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact693 : ¬(SecondCountableTopology (sp56)) :=
  propLogic37 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact694 : ¬(BaireSpace (sp56)) :=
  propLogic39 _ _ _ Shared02.fact510 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact695 : T0Space (sp56) :=
  propLogic54 _ _ _ Shared02.fact530 Shared03.fact422 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact696 : TopologyByExample.TDSpace (sp21) :=
  propLogic32 _ _ _ Shared03.fact1158 Shared01.fact763 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact697 : ¬(T1Space (sp21)) :=
  propLogic30 _ _ _ Shared01.fact766 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic30 _ _ _ Shared01.fact754 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact699 : ¬(T2Space (sp21)) :=
  propLogic30 _ _ _ Shared01.fact768 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact700 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic30 _ _ _ Shared01.fact744 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact701 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic30 _ _ _ Shared01.fact769 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic30 _ _ _ Shared01.fact760 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact703 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact707 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared01.fact739 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact708 : ¬(CompactSpace (sp21)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact709 : LocallyCompactSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact667 Shared01.fact755 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact710 : ¬(PrespectralSpace (sp21)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact711 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact652 Shared01.fact730 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact714 : ¬(Finite (sp21)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact715 : ¬(Countable (sp21)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact716 : FirstCountableTopology (sp21) :=
  propLogic32 _ _ _ Shared01.fact666 Shared01.fact750 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact717 : ¬(SecondCountableTopology (sp21)) :=
  propLogic30 _ _ _ Shared01.fact758 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact718 : ¬(BaireSpace (sp21)) :=
  propLogic30 _ _ _ Shared01.fact723 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact719 : T0Space (sp21) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared01.fact764 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact720 : TopologyByExample.TDSpace (sp42) :=
  propLogic32 _ _ _ Shared03.fact1158 Shared03.fact562 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact721 : T1Space (sp42) :=
  propLogic32 _ _ _ Shared01.fact678 Shared03.fact681 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact722 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact679 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact723 : ¬(T2Space (sp42)) :=
  propLogic30 _ _ _ Shared03.fact682 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact724 : TopologyByExample.DSpace (sp42) :=
  propLogic32 _ _ _ Shared03.fact1155 Shared03.fact541 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact725 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact569 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact726 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact559 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact728 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact732 : ¬(CompactSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact733 : LocallyCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared01.fact667 Shared03.fact680 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact734 : ¬(PrespectralSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact536 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact736 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact737 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact738 : ¬(Finite (sp42)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact739 : ¬(Countable (sp42)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact740 : FirstCountableTopology (sp42) :=
  propLogic32 _ _ _ Shared01.fact666 Shared03.fact547 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact741 : SecondCountableTopology (sp42) :=
  propLogic32 _ _ _ Shared01.fact672 Shared03.fact555 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact742 : ¬(BaireSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact532 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : T0Space (sp42) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared03.fact565 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact744 : TopologyByExample.TDSpace (sp5) :=
  propLogic54 _ _ _ Shared03.fact420 Shared02.fact634 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : ¬(T1Space (sp5)) :=
  propLogic37 _ _ _ Shared02.fact636 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact746 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact747 : ¬(T2Space (sp5)) :=
  propLogic39 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact748 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact619 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact639 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact750 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact633 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic39 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic39 _ _ _ fact496 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic39 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic39 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic39 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : CompactSpace (sp5) :=
  propLogic54 _ _ _ Shared03.fact401 Shared02.fact614 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic39 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(PrespectralSpace (sp5)) :=
  propLogic39 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact612 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic39 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : ¬(Finite (sp5)) :=
  propLogic39 _ _ _ fact520 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(Countable (sp5)) :=
  propLogic37 _ _ _ Shared02.fact618 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(FirstCountableTopology (sp5)) :=
  propLogic39 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(SecondCountableTopology (sp5)) :=
  propLogic39 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : BaireSpace (sp5) :=
  propLogic54 _ _ _ Shared03.fact398 Shared02.fact610 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : T0Space (sp5) :=
  propLogic54 _ _ _ Shared03.fact422 Shared02.fact635 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ _ Shared03.fact420 Shared02.fact413 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact769 : TopologyByExample.TDSpace (sp13) :=
  propLogic54 _ _ _ Shared03.fact721 fact768 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition770 : Nonempty (sp67) := by
  have h1589 : Nonempty (sp67) := inferInstance
  exact h1589
private theorem fact771 : ¬(T1Space (sp31)) :=
  have _h1590 : Nonempty (sp67) := condition770
  have _h1591 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact414 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact772 : ¬(T1Space (sp13)) :=
  propLogic37 _ _ _ fact771 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact773 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact718 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact774 : ¬(T2Space (sp13)) :=
  propLogic39 _ _ _ Shared03.fact732 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact775 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ _ Shared03.fact411 Shared02.fact405 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact776 : TopologyByExample.DSpace (sp13) :=
  propLogic54 _ _ _ Shared03.fact689 fact775 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact777 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact690 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact778 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact691 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact779 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic39 _ _ _ Shared03.fact685 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact780 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact722 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact781 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact693 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact782 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact692 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact783 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  have _h1616 : Nonempty (sp67) := condition770
  have _h1617 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ fact505 («conditional_rule.product-core-compact» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact784 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic37 _ _ _ fact783 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact785 : CompactSpace (sp31) :=
  propLogic6 _ _ _ Shared03.fact401 Shared02.fact400 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact786 : CompactSpace (sp13) :=
  propLogic54 _ _ _ Shared03.fact701 fact785 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact787 : ¬(LocallyCompactSpace (sp31)) :=
  have _h1626 : Nonempty (sp67) := condition770
  have _h1627 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic58 _ _ _ fact508 («conditional_rule.product-locally-compact-factors» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact788 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic37 _ _ _ fact787 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact789 : ¬(PrespectralSpace (sp31)) :=
  have _h1632 : Nonempty (sp67) := condition770
  have _h1633 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ fact510 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact790 : ¬(PrespectralSpace (sp13)) :=
  propLogic37 _ _ _ fact789 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact791 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  have _h1638 : Nonempty (sp67) := condition770
  have _h1639 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic64 _ _ _ _ _ Shared02.fact399 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact792 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic37 _ _ _ fact791 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  have _h1644 : Nonempty (sp67) := condition770
  have _h1645 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact409 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact794 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic37 _ _ _ fact793 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact795 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact736 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact796 : ¬(Finite (sp13)) :=
  propLogic39 _ _ _ Shared03.fact715 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact797 : ¬(Countable (sp13)) :=
  propLogic39 _ _ _ Shared03.fact711 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact798 : ¬(FirstCountableTopology (sp13)) :=
  propLogic39 _ _ _ Shared03.fact684 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact799 : ¬(SecondCountableTopology (sp13)) :=
  propLogic39 _ _ _ Shared03.fact714 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact800 : BaireSpace (sp31) :=
  have _h1660 : Nonempty (sp67) := condition770
  have _h1661 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic63 _ _ _ _ _ _ _ Shared03.fact398 Shared02.fact402 Shared02.fact417 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact801 : BaireSpace (sp13) :=
  propLogic54 _ _ _ Shared02.fact701 fact800 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact802 : T0Space (sp31) :=
  propLogic6 _ _ _ Shared03.fact422 Shared02.fact412 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact803 : T0Space (sp13) :=
  propLogic54 _ _ _ Shared03.fact728 fact802 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact804 : TopologyByExample.TDSpace (sp35) :=
  propLogic6 _ _ _ Shared03.fact420 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact805 : TopologyByExample.TDSpace (sp16) :=
  propLogic54 _ _ _ Shared03.fact721 fact804 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact806 : T1Space (sp35) :=
  propLogic6 _ _ _ Shared03.fact410 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact807 : T1Space (sp16) :=
  propLogic54 _ _ _ Shared03.fact688 fact806 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact718 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact809 : ¬(T2Space (sp16)) :=
  propLogic39 _ _ _ Shared03.fact732 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact810 : TopologyByExample.DSpace (sp35) :=
  propLogic6 _ _ _ Shared03.fact411 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact811 : TopologyByExample.DSpace (sp16) :=
  propLogic54 _ _ _ Shared03.fact689 fact810 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact690 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact813 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact691 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact814 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic39 _ _ _ Shared03.fact685 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact815 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact722 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact816 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact693 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact817 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact692 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact818 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  have _h1698 : Nonempty (sp67) := condition770
  have _h1699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic29 _ _ _ fact505 («conditional_rule.product-core-compact» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic37 _ _ _ fact818 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact820 : CompactSpace (sp35) :=
  propLogic6 _ _ _ Shared03.fact401 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact821 : CompactSpace (sp16) :=
  propLogic54 _ _ _ Shared03.fact701 fact820 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact822 : ¬(LocallyCompactSpace (sp35)) :=
  have _h1708 : Nonempty (sp67) := condition770
  have _h1709 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic58 _ _ _ fact508 («conditional_rule.product-locally-compact-factors» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact823 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic37 _ _ _ fact822 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact824 : ¬(PrespectralSpace (sp35)) :=
  have _h1714 : Nonempty (sp67) := condition770
  have _h1715 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic29 _ _ _ fact510 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact825 : ¬(PrespectralSpace (sp16)) :=
  propLogic37 _ _ _ fact824 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h1720 : Nonempty (sp67) := condition770
  have _h1721 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic64 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact827 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic37 _ _ _ fact826 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h1726 : Nonempty (sp67) := condition770
  have _h1727 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic37 _ _ _ fact828 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact736 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact831 : ¬(Finite (sp16)) :=
  propLogic39 _ _ _ Shared03.fact715 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact832 : ¬(Countable (sp16)) :=
  propLogic39 _ _ _ Shared03.fact711 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact833 : ¬(FirstCountableTopology (sp16)) :=
  propLogic39 _ _ _ Shared03.fact684 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact834 : ¬(SecondCountableTopology (sp16)) :=
  propLogic39 _ _ _ Shared03.fact714 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact835 : BaireSpace (sp35) :=
  have _h1742 : Nonempty (sp67) := condition770
  have _h1743 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic63 _ _ _ _ _ _ _ Shared03.fact398 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact836 : BaireSpace (sp16) :=
  propLogic54 _ _ _ Shared02.fact701 fact835 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact837 : T0Space (sp35) :=
  propLogic6 _ _ _ Shared03.fact422 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact838 : T0Space (sp16) :=
  propLogic54 _ _ _ Shared03.fact728 fact837 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact839 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic27 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact840 : ¬(T1Space (sp11)) :=
  propLogic27 _ _ _ Shared03.fact928 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1756 : Nonempty (sp67) := condition770
  have _h1757 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic99 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact842 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic30 _ _ _ fact841 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact843 : ¬(T2Space (sp35)) :=
  have _h1762 : Nonempty (sp67) := condition770
  have _h1763 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact844 : ¬(T2Space (sp11)) :=
  propLogic30 _ _ _ fact843 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact845 : TopologyByExample.DSpace (sp11) :=
  propLogic32 _ _ _ Shared03.fact922 fact810 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact846 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic6 _ _ _ Shared03.fact424 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact847 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic32 _ _ _ Shared03.fact921 fact846 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact848 : TopologyByExample.SoberSpace (sp35) :=
  propLogic6 _ _ _ Shared03.fact419 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact849 : TopologyByExample.SoberSpace (sp11) :=
  propLogic32 _ _ _ Shared03.fact920 fact848 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact850 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h1778 : Nonempty (sp67) := condition770
  have _h1779 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact851 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic30 _ _ _ fact850 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h1784 : Nonempty (sp67) := condition770
  have _h1785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic62 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact853 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic30 _ _ _ fact852 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h1790 : Nonempty (sp67) := condition770
  have _h1791 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact855 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic30 _ _ _ fact854 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact856 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h1796 : Nonempty (sp67) := condition770
  have _h1797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact857 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic30 _ _ _ fact856 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact858 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic30 _ _ _ fact818 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact859 : CompactSpace (sp11) :=
  propLogic32 _ _ _ Shared03.fact914 fact820 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact860 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic30 _ _ _ fact822 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact861 : ¬(PrespectralSpace (sp11)) :=
  propLogic30 _ _ _ fact824 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact862 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic30 _ _ _ fact826 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact863 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic30 _ _ _ fact828 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact864 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1814 : Nonempty (sp67) := condition770
  have _h1815 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact865 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic30 _ _ _ fact864 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact866 : ¬(Finite (sp35)) :=
  have _h1820 : Nonempty (sp67) := condition770
  have _h1821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact867 : ¬(Finite (sp11)) :=
  propLogic30 _ _ _ fact866 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact868 : ¬(Countable (sp35)) :=
  have _h1826 : Nonempty (sp67) := condition770
  have _h1827 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic34 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact869 : ¬(Countable (sp11)) :=
  propLogic30 _ _ _ fact868 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact870 : ¬(FirstCountableTopology (sp35)) :=
  have _h1832 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic16 _ _ Shared03.fact415 («conditional_rule.product-first-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact871 : ¬(FirstCountableTopology (sp11)) :=
  propLogic30 _ _ _ fact870 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact872 : ¬(SecondCountableTopology (sp35)) :=
  have _h1837 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic16 _ _ Shared03.fact418 («conditional_rule.product-second-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact873 : ¬(SecondCountableTopology (sp11)) :=
  propLogic30 _ _ _ fact872 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact874 : BaireSpace (sp11) :=
  propLogic32 _ _ _ Shared03.fact911 fact835 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact875 : T0Space (sp11) :=
  propLogic32 _ _ _ Shared03.fact919 fact837 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact876 : TopologyByExample.TDSpace (sp61) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared03.fact420 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact877 : T1Space (sp61) :=
  propLogic54 _ _ _ Shared01.fact678 Shared03.fact410 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact878 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic37 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact879 : ¬(T2Space (sp61)) :=
  propLogic37 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact880 : TopologyByExample.DSpace (sp61) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared03.fact411 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact881 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic54 _ _ _ Shared01.fact679 Shared03.fact424 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact882 : TopologyByExample.SoberSpace (sp61) :=
  propLogic54 _ _ _ Shared01.fact674 Shared03.fact419 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact883 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic37 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact884 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic37 _ _ _ fact496 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact885 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic37 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact886 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic37 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact887 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic37 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact888 : ¬(CompactSpace (sp61)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact889 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic37 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact890 : ¬(PrespectralSpace (sp61)) :=
  propLogic37 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact891 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic54 _ _ _ Shared01.fact652 Shared03.fact400 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact892 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic37 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic37 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact894 : ¬(Finite (sp61)) :=
  propLogic37 _ _ _ fact520 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact895 : ¬(Countable (sp61)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact896 : ¬(FirstCountableTopology (sp61)) :=
  propLogic37 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact897 : ¬(SecondCountableTopology (sp61)) :=
  propLogic37 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact898 : BaireSpace (sp61) :=
  propLogic54 _ _ _ Shared01.fact646 Shared03.fact398 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact899 : T0Space (sp61) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact422 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact900 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact901 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact900 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact902 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact901 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact903 : R0Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact902 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact904 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact905 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact904 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact906 : T0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact907 : T1Space TopologyByExample.SequentialFan :=
  propLogic13 _ _ _ fact903 fact906 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact908 : T1Space (sp65) :=
  propLogic20 _ _ fact907 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact909 : TopologyByExample.TDSpace (sp65) :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact910 : TopologyByExample.TDSpace (sp57) :=
  propLogic54 _ _ _ Shared03.fact1158 fact909 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact911 : T1Space (sp57) :=
  propLogic54 _ _ _ Shared01.fact678 fact908 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact912 : TopologyByExample.KCSpace (sp65) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact913 : TopologyByExample.KCSpace (sp57) :=
  propLogic54 _ _ _ Shared01.fact651 fact912 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact914 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact915 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact914 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact916 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic46 _ _ _ fact902 fact915 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact917 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact918 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic23 _ _ _ fact916 fact917 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact919 : ¬(T2Space (sp65)) :=
  propLogic82 _ _ _ fact918 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact920 : ¬(T2Space (sp57)) :=
  propLogic37 _ _ _ fact919 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact921 : TopologyByExample.DSpace (sp65) :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact922 : TopologyByExample.DSpace (sp57) :=
  propLogic54 _ _ _ Shared03.fact1155 fact921 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact923 : T25Space TopologyByExample.SequentialFan :=
  propLogic8 _ _ _ fact906 fact902 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact924 : T2Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact925 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ fact924 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact926 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic54 _ _ _ Shared01.fact679 fact925 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact927 : TopologyByExample.SoberSpace (sp65) :=
  propLogic106 _ _ _ _ _ _ _ _ _ _ fact924 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact928 : TopologyByExample.SoberSpace (sp57) :=
  propLogic54 _ _ _ Shared01.fact674 fact927 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact929 : ¬(FirstCountableTopology (sp65)) :=
  propLogic16 _ _ fact917 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic2 _ _ fact929 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp65)))
private theorem fact931 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic37 _ _ _ fact930 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact932 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic7 _ _ _ fact909 fact930 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact933 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic37 _ _ _ fact932 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact934 : Countable (sp65) :=
  propLogic20 _ _ fact914 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact935 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic18 _ _ fact917 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact936 : ¬(SecondCountableTopology (sp65)) :=
  propLogic16 _ _ fact935 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact937 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic5 _ _ _ fact934 fact936 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp65)))
private theorem fact938 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic2 _ _ fact937 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact939 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic37 _ _ _ fact938 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact940 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic37 _ _ _ fact937 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact941 : TopologyByExample.SoberSpace TopologyByExample.SequentialFan :=
  propLogic10 _ _ _ fact905 fact906 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.SequentialFan)))
private theorem fact942 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact918 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact943 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.SequentialFan) :=
  propLogic26 _ _ _ fact941 fact942 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact944 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic81 _ _ _ _ fact943 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact945 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic37 _ _ _ fact944 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact946 : ¬(CompactSpace (sp57)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact947 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ fact942 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact948 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic37 _ _ _ fact947 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact949 : ¬(PrespectralSpace (sp65)) :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact950 : ¬(PrespectralSpace (sp57)) :=
  propLogic37 _ _ _ fact949 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact951 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ fact924 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact952 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic54 _ _ _ Shared01.fact652 fact951 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact953 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact905 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact954 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact935 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic128 _ _ _ _ _ fact914 fact907 fact953 fact954 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact956 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic16 _ _ fact955 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic37 _ _ _ fact956 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact958 : ¬(CompletelyRegularSpace (sp65)) :=
  propLogic84 _ _ _ _ fact907 fact918 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact959 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic18 _ _ fact958 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp65)))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic37 _ _ _ fact959 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact961 : ¬(Finite (sp65)) :=
  propLogic15 _ _ fact954 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact962 : ¬(Finite (sp57)) :=
  propLogic37 _ _ _ fact961 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact963 : ¬(Countable (sp57)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact964 : ¬(FirstCountableTopology (sp57)) :=
  propLogic37 _ _ _ fact929 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact965 : ¬(SecondCountableTopology (sp57)) :=
  propLogic37 _ _ _ fact936 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact966 : BaireSpace (sp65) :=
  propLogic19 _ _ fact953 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact967 : BaireSpace (sp57) :=
  propLogic54 _ _ _ Shared01.fact646 fact966 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact968 : T0Space (sp65) :=
  propLogic20 _ _ fact906 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact969 : T0Space (sp57) :=
  propLogic54 _ _ _ Shared03.fact1161 fact968 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact970 : TopologyByExample.TDSpace (sp24) :=
  propLogic53 _ _ _ Shared03.fact420 Shared02.fact275 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact971 : ¬(T1Space (sp24)) :=
  propLogic34 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact972 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact649 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact973 : ¬(T2Space (sp24)) :=
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact974 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact640 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact975 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact976 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact655 («conditional_rule.sum-sober» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact977 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic29 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact978 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact642 («conditional_rule.sum-scott» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact979 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic29 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact980 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic29 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact981 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic29 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact982 : CompactSpace (sp24) :=
  propLogic53 _ _ _ Shared03.fact401 Shared03.fact630 («conditional_rule.sum-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact983 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic29 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact984 : ¬(PrespectralSpace (sp24)) :=
  propLogic29 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact985 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic53 _ _ _ Shared03.fact400 Shared02.fact254 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic29 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact669 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact988 : ¬(Finite (sp24)) :=
  propLogic34 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact989 : ¬(Countable (sp24)) :=
  propLogic34 _ _ _ Shared03.fact638 («conditional_rule.sum-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact990 : ¬(FirstCountableTopology (sp24)) :=
  propLogic29 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact991 : ¬(SecondCountableTopology (sp24)) :=
  propLogic34 _ _ _ Shared03.fact653 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact992 : BaireSpace (sp24) :=
  propLogic53 _ _ _ Shared03.fact398 Shared03.fact623 («conditional_rule.sum-baire» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact993 : T0Space (sp24) :=
  propLogic53 _ _ _ Shared03.fact422 Shared03.fact647 («conditional_rule.sum-t0» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact994 : TopologyByExample.TDSpace (sp49) :=
  propLogic53 _ _ _ Shared03.fact721 Shared03.fact420 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact995 : T1Space (sp49) :=
  propLogic53 _ _ _ Shared03.fact688 Shared03.fact410 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact996 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact718 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact997 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ Shared03.fact732 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact998 : TopologyByExample.DSpace (sp49) :=
  propLogic53 _ _ _ Shared03.fact689 Shared03.fact411 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact999 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact690 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1000 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact691 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1001 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic29 _ _ _ Shared03.fact685 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1002 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact722 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1003 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact693 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1004 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact692 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1005 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic34 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1006 : CompactSpace (sp49) :=
  propLogic53 _ _ _ Shared03.fact701 Shared03.fact401 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1007 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic34 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1008 : ¬(PrespectralSpace (sp49)) :=
  propLogic34 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1009 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic53 _ _ _ Shared01.fact392 Shared03.fact400 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1010 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic34 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1011 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact736 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1012 : ¬(Finite (sp49)) :=
  propLogic29 _ _ _ Shared03.fact715 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1013 : ¬(Countable (sp49)) :=
  propLogic29 _ _ _ Shared03.fact711 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1014 : ¬(FirstCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared03.fact684 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1015 : ¬(SecondCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared03.fact714 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1016 : BaireSpace (sp49) :=
  propLogic53 _ _ _ Shared02.fact701 Shared03.fact398 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1017 : T0Space (sp49) :=
  propLogic53 _ _ _ Shared03.fact728 Shared03.fact422 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1018 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1019 : ¬(T1Space (sp44)) :=
  propLogic39 _ _ _ Shared03.fact928 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1020 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic37 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1021 : ¬(T2Space (sp44)) :=
  propLogic37 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1022 : TopologyByExample.DSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact922 Shared03.fact411 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1023 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact921 Shared03.fact424 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1024 : TopologyByExample.SoberSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact920 Shared03.fact419 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1025 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic37 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1026 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic37 _ _ _ fact496 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1027 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic37 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1028 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic37 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1029 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic37 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1030 : CompactSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact914 Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1031 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic37 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1032 : ¬(PrespectralSpace (sp44)) :=
  propLogic37 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1033 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact913 Shared03.fact400 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1034 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic37 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1035 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic37 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1036 : ¬(Finite (sp44)) :=
  propLogic37 _ _ _ fact520 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1037 : ¬(Countable (sp44)) :=
  propLogic39 _ _ _ Shared03.fact918 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1038 : ¬(FirstCountableTopology (sp44)) :=
  propLogic37 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1039 : ¬(SecondCountableTopology (sp44)) :=
  propLogic37 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1040 : BaireSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact911 Shared03.fact398 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1041 : T0Space (sp44) :=
  propLogic54 _ _ _ Shared03.fact919 Shared03.fact422 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1042 : TopologyByExample.TDSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact1358 Shared03.fact420 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1043 : T1Space (sp52) :=
  propLogic53 _ _ _ Shared03.fact1362 Shared03.fact410 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1044 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1045 : ¬(T2Space (sp52)) :=
  propLogic34 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1046 : TopologyByExample.DSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact1354 Shared03.fact411 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1047 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact1363 Shared03.fact424 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1048 : TopologyByExample.SoberSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact1356 Shared03.fact419 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1049 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic34 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1050 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic34 _ _ _ fact496 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1051 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic34 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1052 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic34 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1053 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic34 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1054 : CompactSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact1346 Shared03.fact401 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1055 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic34 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1056 : ¬(PrespectralSpace (sp52)) :=
  propLogic34 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1057 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact1345 Shared03.fact400 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1058 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic34 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1060 : ¬(Finite (sp52)) :=
  propLogic34 _ _ _ fact520 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1061 : ¬(Countable (sp52)) :=
  propLogic29 _ _ _ Shared03.fact1351 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1062 : ¬(FirstCountableTopology (sp52)) :=
  propLogic34 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1063 : ¬(SecondCountableTopology (sp52)) :=
  propLogic34 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1064 : BaireSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact1342 Shared03.fact398 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1065 : T0Space (sp52) :=
  propLogic53 _ _ _ Shared03.fact1361 Shared03.fact422 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1066 : TopologyByExample.TDSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1358 fact909 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1067 : T1Space (sp48) :=
  propLogic53 _ _ _ Shared03.fact1362 fact908 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1068 : TopologyByExample.KCSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1344 fact912 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1069 : ¬(T2Space (sp48)) :=
  propLogic34 _ _ _ fact919 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1070 : TopologyByExample.DSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1354 fact921 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1071 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1363 fact925 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1072 : TopologyByExample.SoberSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1356 fact927 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1073 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic34 _ _ _ fact930 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1074 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic34 _ _ _ fact932 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1075 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic34 _ _ _ fact938 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1076 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic34 _ _ _ fact937 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1077 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic34 _ _ _ fact944 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1078 : CompactSpace (sp65) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1079 : CompactSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1346 fact1078 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1080 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic34 _ _ _ fact947 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1081 : ¬(PrespectralSpace (sp48)) :=
  propLogic34 _ _ _ fact949 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1082 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1345 fact951 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic34 _ _ _ fact956 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic34 _ _ _ fact959 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1085 : ¬(Finite (sp48)) :=
  propLogic34 _ _ _ fact961 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1086 : ¬(Countable (sp48)) :=
  propLogic29 _ _ _ Shared03.fact1351 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1087 : ¬(FirstCountableTopology (sp48)) :=
  propLogic34 _ _ _ fact929 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1088 : ¬(SecondCountableTopology (sp48)) :=
  propLogic34 _ _ _ fact936 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1089 : BaireSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact1342 fact966 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1090 : T0Space (sp48) :=
  propLogic53 _ _ _ Shared03.fact1361 fact968 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1091 : TopologyByExample.TDSpace (sp6) :=
  propLogic54 _ _ _ Shared03.fact420 Shared01.fact710 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1092 : ¬(T1Space (sp6)) :=
  propLogic37 _ _ _ Shared01.fact712 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1093 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1094 : ¬(T2Space (sp6)) :=
  propLogic39 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1095 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic37 _ _ _ Shared01.fact700 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1096 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic37 _ _ _ Shared01.fact714 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1097 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic37 _ _ _ Shared01.fact708 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic39 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1099 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic39 _ _ _ fact496 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1100 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic39 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1101 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic39 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1102 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic39 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1103 : CompactSpace (sp6) :=
  propLogic54 _ _ _ Shared03.fact401 Shared01.fact695 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1104 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic39 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1105 : ¬(PrespectralSpace (sp6)) :=
  propLogic39 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1106 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic37 _ _ _ Shared01.fact693 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic39 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1108 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1109 : ¬(Finite (sp6)) :=
  propLogic39 _ _ _ fact520 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1110 : Countable (sp6) :=
  propLogic54 _ _ _ Shared03.fact409 Shared01.fact699 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : ¬(FirstCountableTopology (sp6)) :=
  propLogic39 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1112 : ¬(SecondCountableTopology (sp6)) :=
  propLogic39 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : BaireSpace (sp6) :=
  propLogic54 _ _ _ Shared03.fact398 Shared01.fact691 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1114 : T0Space (sp6) :=
  propLogic54 _ _ _ Shared03.fact422 Shared01.fact711 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : TopologyByExample.TDSpace (sp10) :=
  propLogic33 _ _ fact379 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1116 : Nonempty (sp33) := by
  have h2316 : Nonempty (OnePoint ℚ) := condition99
  let : Nonempty (OnePoint ℚ) := h2316
  have h2315 : Nonempty (sp33) := inferInstance
  exact h2315
private theorem fact1117 : ¬(T1Space (sp10)) :=
  have _h2317 : Nonempty (sp33) := condition1116
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1118 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2320 : Nonempty (sp33) := condition1116
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1119 : ¬(T2Space (sp10)) :=
  have _h2323 : Nonempty (sp33) := condition1116
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1120 : TopologyByExample.DSpace (sp10) :=
  propLogic33 _ _ fact383 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1121 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic31 _ _ fact384 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1122 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact385 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1123 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic28 _ _ fact386 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1124 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic36 _ _ _ fact387 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1125 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact388 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1126 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact389 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1127 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic31 _ _ fact390 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1128 : CompactSpace (sp10) :=
  propLogic33 _ _ fact391 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1129 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ fact392 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1130 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ fact393 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1131 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact394 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact395 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1133 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2352 : Nonempty (sp33) := condition1116
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1134 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact397 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1135 : Countable (sp10) :=
  propLogic33 _ _ fact398 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1136 : ¬(FirstCountableTopology (sp10)) :=
  propLogic31 _ _ fact399 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1137 : ¬(SecondCountableTopology (sp10)) :=
  propLogic31 _ _ fact400 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1138 : BaireSpace (sp10) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1139 : T0Space (sp10) :=
  propLogic33 _ _ fact402 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1140 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1141 : ¬(T1Space (sp9)) :=
  propLogic27 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1142 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1143 : ¬(T2Space (sp9)) :=
  propLogic27 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1144 : TopologyByExample.DSpace (sp9) :=
  propLogic32 _ _ _ Shared03.fact358 fact775 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1145 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic6 _ _ _ Shared03.fact424 Shared02.fact417 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1146 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic32 _ _ _ Shared03.fact360 fact1145 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1147 : TopologyByExample.SoberSpace (sp31) :=
  propLogic6 _ _ _ Shared03.fact419 Shared02.fact411 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1148 : TopologyByExample.SoberSpace (sp9) :=
  propLogic32 _ _ _ Shared03.fact359 fact1147 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic27 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1150 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  have _h2388 : Nonempty (sp67) := condition770
  have _h2389 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic35 _ _ _ _ _ fact496 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1151 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic30 _ _ _ fact1150 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1152 : ¬(TopologyByExample.BSpace (sp31)) :=
  have _h2394 : Nonempty (sp67) := condition770
  have _h2395 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ fact499 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1153 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic30 _ _ _ fact1152 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1154 : ¬(TopologyByExample.CSpace (sp31)) :=
  have _h2400 : Nonempty (sp67) := condition770
  have _h2401 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ fact498 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic30 _ _ _ fact1154 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1156 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic30 _ _ _ fact783 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1157 : CompactSpace (sp9) :=
  propLogic32 _ _ _ Shared03.fact113 fact785 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1158 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic30 _ _ _ fact787 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1159 : ¬(PrespectralSpace (sp9)) :=
  propLogic30 _ _ _ fact789 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1160 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ _ fact791 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic30 _ _ _ fact793 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1162 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1163 : ¬(Finite (sp9)) :=
  propLogic27 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1164 : Countable (sp31) :=
  propLogic6 _ _ _ Shared03.fact409 Shared02.fact404 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1165 : Countable (sp9) :=
  propLogic32 _ _ _ Shared03.fact135 fact1164 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1166 : ¬(FirstCountableTopology (sp31)) :=
  have _h2426 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic16 _ _ Shared03.fact415 («conditional_rule.product-first-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1167 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ _ fact1166 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1168 : ¬(SecondCountableTopology (sp31)) :=
  have _h2431 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic16 _ _ Shared03.fact418 («conditional_rule.product-second-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1169 : ¬(SecondCountableTopology (sp9)) :=
  propLogic30 _ _ _ fact1168 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1170 : BaireSpace (sp9) :=
  propLogic32 _ _ _ Shared03.fact361 fact800 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1171 : T0Space (sp9) :=
  propLogic32 _ _ _ Shared03.fact177 fact802 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2439 : Nonempty (sp67) := condition770
  have _h2440 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic99 _ _ _ Shared02.fact408 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1173 : ¬(T2Space (sp31)) :=
  have _h2443 : Nonempty (sp67) := condition770
  have _h2444 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact415 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp31)) :=
  have _h2447 : Nonempty (sp67) := condition770
  have _h2448 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic29 _ _ _ fact494 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1175 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2451 : Nonempty (sp67) := condition770
  have _h2452 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact418 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1176 : ¬(Finite (sp31)) :=
  have _h2455 : Nonempty (sp67) := condition770
  have _h2456 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition438
  propLogic34 _ _ _ Shared02.fact406 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1177 : TopologyByExample.TDSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact420 Shared03.fact860 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1178 : T1Space (sp40) :=
  propLogic53 _ _ _ Shared03.fact410 Shared03.fact854 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1179 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1180 : ¬(T2Space (sp40)) :=
  propLogic29 _ _ _ Shared03.fact423 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1181 : TopologyByExample.DSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact411 Shared02.fact864 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1182 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact424 Shared02.fact899 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1183 : TopologyByExample.SoberSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact419 Shared02.fact891 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1184 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic29 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1185 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic29 _ _ _ fact496 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1186 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic29 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1187 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic29 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1188 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic29 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1189 : CompactSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact401 Shared03.fact868 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1190 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic29 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1191 : ¬(PrespectralSpace (sp40)) :=
  propLogic29 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1192 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic34 _ _ _ Shared03.fact866 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1193 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic29 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1194 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1195 : ¬(Finite (sp40)) :=
  propLogic29 _ _ _ fact520 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1196 : Countable (sp40) :=
  propLogic53 _ _ _ Shared03.fact409 Shared03.fact877 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1197 : ¬(FirstCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1198 : ¬(SecondCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1199 : BaireSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact398 Shared02.fact1259 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1200 : T0Space (sp40) :=
  propLogic53 _ _ _ Shared03.fact422 Shared03.fact898 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1201 : TopologyByExample.TDSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact382 fact909 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1202 : T1Space (sp43) :=
  propLogic54 _ _ _ Shared01.fact378 fact908 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1203 : TopologyByExample.KCSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact370 fact912 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1204 : ¬(T2Space (sp43)) :=
  propLogic37 _ _ _ fact919 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1205 : TopologyByExample.DSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact379 fact921 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1206 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact385 fact925 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1207 : TopologyByExample.SoberSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact375 fact927 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1208 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic39 _ _ _ Shared01.fact362 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1209 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact383 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1210 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact365 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1211 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1212 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact376 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1213 : ¬(CompactSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1214 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact361 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1215 : ¬(PrespectralSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact374 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1216 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact371 fact951 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1217 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1218 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic37 _ _ _ fact959 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1219 : ¬(Finite (sp43)) :=
  propLogic39 _ _ _ Shared01.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1220 : Countable (sp43) :=
  propLogic54 _ _ _ Shared01.fact377 fact934 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1221 : ¬(FirstCountableTopology (sp43)) :=
  propLogic37 _ _ _ fact929 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1222 : ¬(SecondCountableTopology (sp43)) :=
  propLogic37 _ _ _ fact936 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1223 : BaireSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact367 fact966 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1224 : T0Space (sp43) :=
  propLogic54 _ _ _ Shared01.fact384 fact968 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1225 : TopologyByExample.TDSpace (sp39) :=
  propLogic53 _ _ _ Shared03.fact420 Shared00.fact525 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1226 : ¬(T1Space (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1112 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1227 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1228 : ¬(T2Space (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1114 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1229 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1095 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1230 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1107 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1231 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1108 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1232 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic29 _ _ _ fact494 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1233 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact496 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1234 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic29 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1235 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic29 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1236 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic29 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1237 : CompactSpace (sp39) :=
  propLogic53 _ _ _ Shared03.fact401 Shared03.fact1282 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic29 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : ¬(PrespectralSpace (sp39)) :=
  propLogic29 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic53 _ _ _ Shared03.fact400 Shared02.fact1185 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic29 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(Finite (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1101 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : Countable (sp39) :=
  propLogic53 _ _ _ Shared03.fact409 Shared03.fact1093 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(FirstCountableTopology (sp39)) :=
  propLogic29 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(SecondCountableTopology (sp39)) :=
  propLogic29 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : BaireSpace (sp39) :=
  propLogic53 _ _ _ Shared03.fact398 Shared03.fact1090 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : T0Space (sp39) :=
  propLogic53 _ _ _ Shared03.fact422 Shared03.fact1106 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : TopologyByExample.TDSpace (sp45) :=
  propLogic33 _ _ fact575 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1250 : ¬(T1Space (sp45)) :=
  have _h2605 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1251 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2608 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1252 : ¬(T2Space (sp45)) :=
  have _h2611 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1253 : TopologyByExample.DSpace (sp45) :=
  propLogic33 _ _ fact581 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1254 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic31 _ _ fact583 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1255 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic31 _ _ fact585 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1256 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic28 _ _ fact587 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1257 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic36 _ _ _ fact589 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1258 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ fact591 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1259 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ fact593 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1260 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic31 _ _ fact595 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1261 : CompactSpace (sp45) :=
  propLogic33 _ _ fact622 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1262 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic31 _ _ fact598 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1263 : ¬(PrespectralSpace (sp45)) :=
  propLogic31 _ _ fact600 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1264 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic33 _ _ fact602 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1265 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ fact604 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1266 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2640 : Nonempty (sp68) := condition577
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1267 : ¬(Finite (sp45)) :=
  propLogic31 _ _ fact607 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1268 : Countable (sp45) :=
  propLogic33 _ _ fact609 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1269 : ¬(FirstCountableTopology (sp45)) :=
  propLogic31 _ _ fact611 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1270 : ¬(SecondCountableTopology (sp45)) :=
  propLogic31 _ _ fact613 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1271 : BaireSpace (sp45) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1272 : T0Space (sp45) :=
  propLogic33 _ _ fact617 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1273 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1274 : ¬(T1Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1275 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1276 : ¬(T2Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1277 : TopologyByExample.DSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact358 Shared03.fact411 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1278 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact360 Shared03.fact424 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1279 : TopologyByExample.SoberSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact359 Shared03.fact419 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1280 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic39 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1281 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic37 _ _ _ fact496 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1282 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic37 _ _ _ fact499 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1283 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic37 _ _ _ fact498 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1284 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic37 _ _ _ fact505 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1285 : CompactSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact113 Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1286 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic37 _ _ _ fact508 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1287 : ¬(PrespectralSpace (sp41)) :=
  propLogic37 _ _ _ fact510 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1288 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact362 Shared03.fact400 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1289 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic37 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1290 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1291 : ¬(Finite (sp41)) :=
  propLogic39 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1292 : Countable (sp41) :=
  propLogic54 _ _ _ Shared03.fact135 Shared03.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1293 : ¬(FirstCountableTopology (sp41)) :=
  propLogic37 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1294 : ¬(SecondCountableTopology (sp41)) :=
  propLogic37 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1295 : BaireSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact361 Shared03.fact398 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1296 : T0Space (sp41) :=
  propLogic54 _ _ _ Shared03.fact177 Shared03.fact422 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1297 : TopologyByExample.TDSpace (sp17) :=
  propLogic32 _ _ _ Shared03.fact1158 Shared02.fact634 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1298 : ¬(T1Space (sp17)) :=
  propLogic30 _ _ _ Shared02.fact636 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1299 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact626 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1300 : ¬(T2Space (sp17)) :=
  propLogic30 _ _ _ Shared02.fact638 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1301 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact619 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1302 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact639 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1303 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact633 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1304 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1305 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1306 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1307 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1308 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared02.fact616 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1309 : ¬(CompactSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1310 : LocallyCompactSpace (sp17) :=
  propLogic32 _ _ _ Shared01.fact667 Shared02.fact627 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1311 : ¬(PrespectralSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1312 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact612 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1313 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1314 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1315 : ¬(Finite (sp17)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1316 : ¬(Countable (sp17)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1317 : FirstCountableTopology (sp17) :=
  propLogic32 _ _ _ Shared01.fact666 Shared02.fact624 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1318 : ¬(SecondCountableTopology (sp17)) :=
  propLogic30 _ _ _ Shared02.fact632 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1319 : BaireSpace (sp17) :=
  propLogic32 _ _ _ Shared01.fact646 Shared02.fact610 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1320 : T0Space (sp17) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared02.fact635 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1321 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1039 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1322 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic30 _ _ _ fact1321 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1323 : ¬(T1Space (sp7)) :=
  propLogic39 _ _ _ Shared02.fact473 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1324 : ¬(T1Space (sp2)) :=
  propLogic30 _ _ _ fact1323 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1325 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic39 _ _ _ Shared02.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1326 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic30 _ _ _ fact1325 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1327 : ¬(T2Space (sp7)) :=
  propLogic39 _ _ _ Shared02.fact474 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1328 : ¬(T2Space (sp2)) :=
  propLogic30 _ _ _ fact1327 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1009 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1330 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ _ fact1329 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1331 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1012 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1332 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic30 _ _ _ fact1331 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1333 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic27 _ _ _ Shared02.fact1053 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1334 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact462 Shared00.fact1029 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1335 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic32 _ _ _ Shared02.fact1064 fact1334 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1336 : LocallyCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact461 Shared00.fact1033 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1337 : LocallyCompactSpace (sp2) :=
  propLogic32 _ _ _ Shared02.fact1063 fact1336 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1338 : ¬(PrespectralSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1025 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1339 : ¬(PrespectralSpace (sp2)) :=
  propLogic30 _ _ _ fact1338 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1035 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic30 _ _ _ fact1340 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic39 _ _ _ Shared02.fact476 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1343 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic30 _ _ _ fact1342 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1344 : ¬(Finite (sp7)) :=
  propLogic39 _ _ _ Shared02.fact465 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1345 : ¬(Finite (sp2)) :=
  propLogic30 _ _ _ fact1344 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1346 : ¬(Countable (sp7)) :=
  propLogic39 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1347 : ¬(Countable (sp2)) :=
  propLogic30 _ _ _ fact1346 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1348 : TopologyByExample.CSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact456 Shared03.fact1236 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1349 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic37 _ _ _ Shared01.fact1370 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1350 : ¬(T1Space (sp8)) :=
  propLogic39 _ _ _ Shared03.fact598 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1351 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact590 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1352 : ¬(T2Space (sp8)) :=
  propLogic39 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1353 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact1308 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1354 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1355 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact1325 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1356 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic37 _ _ _ Shared01.fact1334 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1357 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact594 Shared03.fact1316 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1358 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic37 _ _ _ Shared01.fact1335 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1359 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic37 _ _ _ Shared01.fact1338 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1360 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact122 Shared01.fact1350 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1361 : CompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact111 Shared03.fact1305 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1362 : LocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact121 Shared01.fact1361 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1363 : PrespectralSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact584 Shared01.fact1346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1364 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1365 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact158 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1366 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact601 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1367 : ¬(Finite (sp8)) :=
  propLogic39 _ _ _ Shared03.fact587 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1368 : ¬(Countable (sp8)) :=
  propLogic37 _ _ _ Shared01.fact1352 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1369 : FirstCountableTopology (sp8) :=
  propLogic54 _ _ _ Shared03.fact588 Shared03.fact1312 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1370 : ¬(SecondCountableTopology (sp8)) :=
  propLogic37 _ _ _ Shared03.fact1321 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1371 : BaireSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact582 Shared03.fact1296 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1372 : T0Space (sp8) :=
  propLogic54 _ _ _ Shared03.fact176 Shared03.fact1327 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1373 : TopologyByExample.TDSpace (sp51) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared02.fact275 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1374 : ¬(T1Space (sp51)) :=
  propLogic37 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1375 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact649 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1376 : ¬(T2Space (sp51)) :=
  propLogic37 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1377 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact640 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact655 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1380 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic39 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1381 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact642 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic39 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic39 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared03.fact635 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1385 : ¬(CompactSpace (sp51)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1386 : LocallyCompactSpace (sp51) :=
  propLogic54 _ _ _ Shared01.fact667 Shared03.fact634 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1387 : ¬(PrespectralSpace (sp51)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1388 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic54 _ _ _ Shared01.fact652 Shared02.fact254 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1390 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact669 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1391 : ¬(Finite (sp51)) :=
  propLogic37 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1392 : ¬(Countable (sp51)) :=
  propLogic37 _ _ _ Shared03.fact638 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1393 : FirstCountableTopology (sp51) :=
  propLogic54 _ _ _ Shared01.fact666 Shared03.fact645 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1394 : ¬(SecondCountableTopology (sp51)) :=
  propLogic37 _ _ _ Shared03.fact653 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1395 : BaireSpace (sp51) :=
  propLogic54 _ _ _ Shared01.fact646 Shared03.fact623 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1396 : T0Space (sp51) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact647 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1397 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1370 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1398 : ¬(T1Space (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1373 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1399 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1360 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1400 : ¬(T2Space (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1375 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1334 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1335 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1338 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1404 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact1368 Shared01.fact1350 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1405 : LocallyCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact1215 Shared01.fact1361 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1406 : ¬(PrespectralSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1379 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1409 : ¬(Finite (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1356 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1410 : ¬(Countable (sp4)) :=
  propLogic30 _ _ _ Shared01.fact1352 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1411 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1369 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1412 : ¬(T1Space (sp26)) :=
  propLogic37 _ _ _ Shared02.fact473 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1413 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1414 : ¬(T2Space (sp26)) :=
  propLogic37 _ _ _ Shared02.fact474 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1415 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic37 _ _ _ Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1416 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic37 _ _ _ Shared03.fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1417 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic37 _ _ _ Shared03.fact1324 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1418 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1365 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1419 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1314 Shared03.fact1315 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1420 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1367 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1421 : TopologyByExample.CSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1214 Shared02.fact456 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1422 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1368 Shared02.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1423 : CompactSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1283 Shared03.fact1304 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1424 : LocallyCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1215 Shared02.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1425 : ¬(PrespectralSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1426 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1298 Shared03.fact1301 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1427 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1428 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact476 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1429 : ¬(Finite (sp26)) :=
  propLogic37 _ _ _ Shared02.fact465 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1430 : ¬(Countable (sp26)) :=
  propLogic37 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1431 : FirstCountableTopology (sp26) :=
  propLogic54 _ _ _ Shared03.fact1230 Shared03.fact1311 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1432 : ¬(SecondCountableTopology (sp26)) :=
  propLogic37 _ _ _ Shared03.fact1320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1433 : BaireSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1294 Shared03.fact1295 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1434 : T0Space (sp26) :=
  propLogic54 _ _ _ Shared03.fact1248 Shared03.fact1318 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1435 : TopologyByExample.ScatteredSpace (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1436 : T0Space (sp53) :=
  propLogic0 _ _ fact1435 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp53)))
private theorem fact1437 : AlexandrovDiscrete (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1438 : TopologyByExample.TDSpace (sp53) :=
  propLogic46 _ _ _ fact1436 fact1437 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp53)))
private theorem fact1439 : PreirreducibleSpace (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1440 : ∀ S : Set (Set (sp53)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact1439 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp53)))
private theorem fact1441 : ¬(Countable (sp53)) :=
  have h2990 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2990
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2990
    exact (not_countable))
private theorem fact1442 : ¬(DiscreteTopology (sp53)) :=
  propLogic51 _ _ _ fact1440 fact1441 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp53)) (h1 := h1))
private theorem fact1443 : ¬(T1Space (sp53)) :=
  propLogic25 _ _ _ fact1437 fact1442 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp53)))
private theorem fact1444 : FirstCountableTopology (sp53) :=
  propLogic0 _ _ fact1437 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp53)))
private theorem fact1445 : ¬(Finite (sp53)) :=
  have h3000 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3000
  have h3001 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3000
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3001
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3000
    let h_infinite := h3001
    exact (Infinite.not_finite))
private theorem fact1446 : ¬(Subsingleton (sp53)) :=
  propLogic18 _ _ fact1445 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp53)))
private theorem fact1447 : ¬(T2Space (sp53)) :=
  propLogic25 _ _ _ fact1439 fact1446 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp53)))
private theorem fact1448 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp53)) :=
  propLogic25 _ _ _ fact1444 fact1447 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp53)))
private theorem fact1449 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic2 _ _ fact1448 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp53)))
private theorem fact1450 : TopologyByExample.DSpace (sp53) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1451 : TopologyByExample.SoberSpace (sp53) :=
  propLogic10 _ _ _ fact1435 fact1436 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (sp53)))
private theorem fact1452 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic0 _ _ fact1451 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact1453 : TopologyByExample.BSpace (sp53) :=
  propLogic0 _ _ fact1437 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp53)))
private theorem fact1454 : TopologyByExample.CSpace (sp53) :=
  propLogic0 _ _ fact1453 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp53)))
private theorem fact1455 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic13 _ _ _ fact1454 fact1450 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp53)))
private theorem fact1456 : LocallyCompactSpace (sp53) :=
  propLogic0 _ _ fact1437 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp53)))
private theorem fact1457 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic1 _ _ fact1456 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp53)))
private theorem fact1458 : ¬(LindelofSpace (sp53)) :=
  have h3023 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3023
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3023
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1459 : ¬(SigmaCompactSpace (sp53)) :=
  propLogic18 _ _ fact1458 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp53)))
private theorem fact1460 : ¬(CompactSpace (sp53)) :=
  propLogic2 _ _ fact1459 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp53)))
private theorem fact1461 : PrespectralSpace (sp53) :=
  propLogic0 _ _ fact1453 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp53)))
private theorem fact1462 : TopologyByExample.CoherentSpace (sp53) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1463 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic129 _ _ _ _ fact1437 fact1450 fact1445 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp53)))
private theorem fact1464 : LocallyConnectedSpace (sp53) :=
  propLogic0 _ _ fact1439 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp53)))
private theorem fact1465 : ¬(TopologyByExample.CountablyMetacompactSpace (sp53)) :=
  have h3036 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3036
  have h3037 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3036
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3037
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3036
    let h_infinite := h3037
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1466 : ¬(TopologyByExample.CountablyParacompactSpace (sp53)) :=
  propLogic18 _ _ fact1465 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp53)))
private theorem fact1467 : ¬(PerfectlyNormalSpace (sp53)) :=
  propLogic18 _ _ fact1466 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp53)))
private theorem fact1468 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic25 _ _ _ fact1464 fact1467 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp53)))
private theorem fact1469 : ¬(SecondCountableTopology (sp53)) :=
  propLogic18 _ _ fact1458 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp53)))
private theorem fact1470 : BaireSpace (sp53) :=
  propLogic1 _ _ fact1435 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp53)))
private theorem fact1471 : TopologyByExample.TDSpace (sp14) :=
  propLogic33 _ _ fact720 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1472 : Nonempty (sp42) := by
  have h3049 : Nonempty (ℝ × ℝ) := condition330
  let : Nonempty (ℝ × ℝ) := h3049
  have h3048 : Nonempty (sp42) := inferInstance
  exact h3048
private theorem fact1473 : ¬(T1Space (sp14)) :=
  have _h3050 : Nonempty (sp42) := condition1472
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1474 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3053 : Nonempty (sp42) := condition1472
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1475 : ¬(T2Space (sp14)) :=
  have _h3056 : Nonempty (sp42) := condition1472
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1476 : TopologyByExample.DSpace (sp14) :=
  propLogic33 _ _ fact724 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1477 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact725 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1478 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact726 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1479 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic28 _ _ fact727 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1480 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic36 _ _ _ fact728 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1481 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact729 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1482 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact730 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1483 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic33 _ _ fact731 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1484 : ¬(CompactSpace (sp14)) :=
  propLogic31 _ _ fact732 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1485 : LocallyCompactSpace (sp14) :=
  propLogic33 _ _ fact733 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1486 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ fact734 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1487 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic31 _ _ fact735 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1488 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact736 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1489 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3085 : Nonempty (sp42) := condition1472
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1490 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact738 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1491 : ¬(Countable (sp14)) :=
  propLogic31 _ _ fact739 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1492 : FirstCountableTopology (sp14) :=
  propLogic33 _ _ fact740 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1493 : SecondCountableTopology (sp14) :=
  propLogic33 _ _ fact741 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1494 : BaireSpace (sp14) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1495 : T0Space (sp14) :=
  propLogic33 _ _ fact743 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1496 : TopologyByExample.TDSpace (sp64) :=
  propLogic20 _ _ Shared03.fact1158 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1497 : ¬(T1Space (sp64)) :=
  have _h3102 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1498 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3105 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1499 : ¬(T2Space (sp64)) :=
  have _h3108 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1500 : TopologyByExample.DSpace (sp64) :=
  propLogic20 _ _ Shared03.fact1155 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1501 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic20 _ _ Shared01.fact679 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1502 : TopologyByExample.SoberSpace (sp64) :=
  propLogic20 _ _ Shared01.fact674 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1503 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic16 _ _ Shared02.fact144 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1504 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic107 _ _ _ Shared02.fact218 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1505 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact153 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1506 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact159 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1507 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic20 _ _ Shared03.fact1149 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1508 : ¬(CompactSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact168 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1509 : LocallyCompactSpace (sp64) :=
  propLogic20 _ _ Shared01.fact667 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1510 : ¬(PrespectralSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact171 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1511 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic20 _ _ Shared01.fact652 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1512 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact214 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1513 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3137 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1514 : ¬(Finite (sp64)) :=
  propLogic15 _ _ Shared02.fact203 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1515 : ¬(Countable (sp64)) :=
  propLogic15 _ _ Shared02.fact190 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1516 : FirstCountableTopology (sp64) :=
  propLogic20 _ _ Shared01.fact666 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1517 : SecondCountableTopology (sp64) :=
  propLogic20 _ _ Shared01.fact672 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1518 : BaireSpace (sp64) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1519 : T0Space (sp64) :=
  propLogic20 _ _ Shared03.fact1161 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1520 : TopologyByExample.TDSpace (sp66) :=
  propLogic20 _ _ Shared03.fact1158 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1521 : ¬(T1Space (sp66)) :=
  have _h3154 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1522 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3157 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1523 : ¬(T2Space (sp66)) :=
  have _h3160 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1524 : TopologyByExample.DSpace (sp66) :=
  propLogic20 _ _ Shared03.fact1155 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1525 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic20 _ _ Shared01.fact679 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1526 : TopologyByExample.SoberSpace (sp66) :=
  propLogic20 _ _ Shared01.fact674 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1527 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic15 _ _ Shared02.fact144 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1528 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic15 _ _ Shared02.fact218 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1529 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic15 _ _ Shared02.fact153 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1530 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic15 _ _ Shared02.fact159 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1531 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic20 _ _ Shared03.fact1149 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1532 : CompactSpace (sp66) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1533 : LocallyCompactSpace (sp66) :=
  propLogic20 _ _ Shared01.fact667 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1534 : ¬(PrespectralSpace (sp66)) :=
  propLogic15 _ _ Shared02.fact171 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1535 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic20 _ _ Shared01.fact652 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1536 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic15 _ _ Shared02.fact214 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1537 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3189 : Nonempty (ℝ × ℝ) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1538 : ¬(Finite (sp66)) :=
  propLogic15 _ _ Shared02.fact203 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1539 : ¬(Countable (sp66)) :=
  propLogic15 _ _ Shared02.fact190 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1540 : FirstCountableTopology (sp66) :=
  propLogic20 _ _ Shared01.fact666 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1541 : SecondCountableTopology (sp66) :=
  propLogic20 _ _ Shared01.fact672 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1542 : BaireSpace (sp66) :=
  propLogic20 _ _ Shared01.fact646 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1543 : T0Space (sp66) :=
  propLogic20 _ _ Shared03.fact1161 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1544 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ Shared00.fact1181 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1545 : ¬(T1Space (sp15)) :=
  propLogic29 _ _ _ fact1544 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1547 : ¬(T2Space (sp15)) :=
  propLogic34 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1548 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1549 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1550 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic34 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1551 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1552 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1553 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1554 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic130 _ _ _ Shared03.fact776 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1555 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ fact1554 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1556 : ¬(CompactSpace (sp15)) :=
  propLogic29 _ _ _ fact1555 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1557 : TopologyByExample.SoberSpace (OnePoint ℕ) :=
  propLogic106 _ _ _ _ _ _ _ _ _ _ Shared03.fact770 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1558 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic46 _ _ _ fact1557 Shared03.fact1255 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1559 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1558 Shared03.fact781 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1560 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1559 Shared03.fact63 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1561 : LocallyCompactSpace (sp15) :=
  propLogic53 _ _ _ fact1560 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1562 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ Shared03.fact51 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1563 : ¬(PrespectralSpace (sp15)) :=
  propLogic29 _ _ _ fact1562 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1564 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared03.fact770 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1565 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1564 Shared01.fact225 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1566 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1565 Shared03.fact57 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1567 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic53 _ _ _ fact1566 Shared03.fact6 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1568 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic130 _ _ _ Shared01.fact239 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ fact1568 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1570 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic29 _ _ _ fact1569 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1571 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1572 : ¬(Finite (sp15)) :=
  propLogic34 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1573 : ¬(FirstCountableTopology (sp15)) :=
  propLogic34 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1574 : ¬(SecondCountableTopology (sp15)) :=
  propLogic34 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1575 : ¬(BaireSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1576 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact1269 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1577 : ¬(T1Space (sp38)) :=
  propLogic29 _ _ _ fact1544 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1578 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1579 : ¬(T2Space (sp38)) :=
  propLogic34 _ _ _ Shared02.fact316 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1580 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact1266 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1581 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact557 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1582 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1583 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic34 _ _ _ Shared03.fact1077 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1584 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact1078 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1585 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact1050 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1586 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact1049 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1587 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic53 _ _ _ Shared03.fact1257 Shared03.fact677 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1588 : ¬(CompactSpace (sp38)) :=
  propLogic29 _ _ _ fact1555 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1589 : LocallyCompactSpace (sp38) :=
  propLogic53 _ _ _ fact1560 Shared03.fact676 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1590 : ¬(PrespectralSpace (sp38)) :=
  propLogic29 _ _ _ fact1562 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1591 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic53 _ _ _ fact1566 Shared02.fact295 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1592 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic29 _ _ _ fact1569 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1593 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact318 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1594 : ¬(Finite (sp38)) :=
  propLogic34 _ _ _ Shared02.fact309 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1595 : Countable (sp38) :=
  propLogic53 _ _ _ Shared03.fact1263 Shared03.fact527 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1596 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3312 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3311 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic111 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact1260 Shared03.fact755 h3312
    exact h3311
private theorem fact1597 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic20 _ _ Shared01.fact234 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1598 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3315 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3310 : FirstCountableTopology (OnePoint ℕ) := propLogic46 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1596 fact1597 h3315
    exact h3310
private theorem fact1599 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1598 Shared03.fact793 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1600 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1599 Shared03.fact75 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1601 : FirstCountableTopology (sp38) :=
  propLogic53 _ _ _ fact1600 Shared03.fact546 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1602 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic112 _ _ _ _ _ _ _ _ Shared03.fact755 Shared03.fact1260 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1603 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ fact1602 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1604 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1603 Shared03.fact792 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1605 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1604 Shared03.fact74 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1606 : SecondCountableTopology (sp38) :=
  propLogic53 _ _ _ fact1605 Shared03.fact545 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1607 : ¬(BaireSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact531 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1608 : T0Space (sp38) :=
  propLogic53 _ _ _ Shared03.fact1274 Shared03.fact564 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1609 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact87 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1610 : ¬(T1Space (sp25)) :=
  propLogic39 _ _ _ Shared03.fact89 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1611 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1612 : ¬(T2Space (sp25)) :=
  propLogic39 _ _ _ Shared03.fact90 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1613 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact69 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1614 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1615 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1616 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic39 _ _ _ Shared03.fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1617 : T1Space (OnePoint ℕ) :=
  propLogic20 _ _ Shared01.fact235 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1618 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1617 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1619 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic28 _ _ Shared03.fact776 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1620 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic3 _ _ _ fact1617 fact1619 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1621 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic7 _ _ _ fact1618 fact1620 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1622 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ fact1621 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1623 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic37 _ _ _ fact1622 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1624 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1625 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic7 _ _ _ fact1618 fact1620 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1626 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ fact1625 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic37 _ _ _ fact1626 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared03.fact65 Shared03.fact1256 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1629 : ¬(CompactSpace (sp25)) :=
  propLogic37 _ _ _ fact1554 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1630 : LocallyCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared03.fact79 fact1559 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1631 : ¬(PrespectralSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic54 _ _ _ Shared03.fact58 fact1565 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1635 : ¬(Finite (sp25)) :=
  propLogic39 _ _ _ Shared03.fact73 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1636 : Countable (sp25) :=
  propLogic54 _ _ _ Shared03.fact67 Shared03.fact1262 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1637 : FirstCountableTopology (sp25) :=
  propLogic54 _ _ _ Shared03.fact76 fact1599 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1638 : SecondCountableTopology (sp25) :=
  propLogic54 _ _ _ Shared03.fact82 fact1604 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1639 : BaireSpace (OnePoint ℕ) :=
  propLogic19 _ _ Shared03.fact757 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1640 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1639 Shared03.fact757 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1641 : BaireSpace (sp25) :=
  propLogic54 _ _ _ Shared03.fact56 fact1640 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1642 : T0Space (sp25) :=
  propLogic54 _ _ _ Shared03.fact88 Shared03.fact1273 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1643 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact87 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1644 : ¬(T1Space (sp32)) :=
  propLogic39 _ _ _ Shared03.fact89 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1645 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1646 : ¬(T2Space (sp32)) :=
  propLogic39 _ _ _ Shared03.fact90 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1647 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact69 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1648 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1649 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1650 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic39 _ _ _ Shared03.fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1651 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic37 _ _ _ fact1621 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1652 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1653 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic37 _ _ _ fact1625 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1654 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact65 Shared03.fact1255 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1655 : CompactSpace (OnePoint ℕ) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1656 : CompactSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact60 fact1655 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1657 : LocallyCompactSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact79 fact1558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1658 : ¬(PrespectralSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1659 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact58 fact1564 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1660 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1661 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1662 : ¬(Finite (sp32)) :=
  propLogic39 _ _ _ Shared03.fact73 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1663 : Countable (sp32) :=
  propLogic54 _ _ _ Shared03.fact67 Shared03.fact1261 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1664 : FirstCountableTopology (sp32) :=
  propLogic54 _ _ _ Shared03.fact76 fact1598 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1665 : SecondCountableTopology (sp32) :=
  propLogic54 _ _ _ Shared03.fact82 fact1603 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1666 : BaireSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact56 fact1639 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1667 : T0Space (sp32) :=
  propLogic54 _ _ _ Shared03.fact88 Shared03.fact1272 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1668 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact590 («conditional_rule.sum-kc-space» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1669 : ¬(T2Space (sp3)) :=
  propLogic34 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1670 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic29 _ _ _ fact1548 («conditional_rule.sum-well-filtered» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1671 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic29 _ _ _ fact1549 («conditional_rule.sum-sober» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1672 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic29 _ _ _ fact1550 («conditional_rule.sum-alexandrov» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1673 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic29 _ _ _ fact1551 («conditional_rule.sum-scott» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1674 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic29 _ _ _ fact1552 («conditional_rule.sum-b-space» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1675 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic29 _ _ _ fact1553 («conditional_rule.sum-c-space» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1676 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ _ fact1556 («conditional_rule.sum-compact» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1677 : LocallyCompactSpace (sp3) :=
  propLogic53 _ _ _ fact1561 Shared03.fact121 («conditional_rule.sum-locally-compact» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1678 : ¬(PrespectralSpace (sp3)) :=
  propLogic29 _ _ _ fact1563 («conditional_rule.sum-compact-open-basis» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1679 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact105 («conditional_rule.sum-coherent» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact158 («conditional_rule.sum-noetherian» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1681 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact601 («conditional_rule.sum-zero-dimensional» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1682 : ¬(Finite (sp3)) :=
  propLogic34 _ _ _ Shared03.fact587 («conditional_rule.sum-finite» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1683 : ¬(FirstCountableTopology (sp3)) :=
  propLogic29 _ _ _ fact1573 («conditional_rule.sum-first-countable» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1684 : ¬(SecondCountableTopology (sp3)) :=
  propLogic29 _ _ _ fact1574 («conditional_rule.sum-second-countable» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1685 : ¬(BaireSpace (sp3)) :=
  propLogic29 _ _ _ fact1575 («conditional_rule.sum-baire» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1686 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact229 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1687 : ¬(T1Space (sp0)) :=
  propLogic39 _ _ _ Shared00.fact239 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1688 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact203 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1689 : ¬(T2Space (sp0)) :=
  propLogic39 _ _ _ Shared00.fact240 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1690 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact192 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1691 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact244 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1692 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact227 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1693 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic39 _ _ _ Shared00.fact133 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1694 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact216 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1695 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact141 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1696 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact146 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1697 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact179 fact1628 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1698 : ¬(CompactSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact162 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1699 : LocallyCompactSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact207 fact1630 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1700 : ¬(PrespectralSpace (sp0)) :=
  propLogic37 _ _ _ fact1631 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1701 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact156 fact1632 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1702 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact211 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1703 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1704 : ¬(Finite (sp0)) :=
  propLogic39 _ _ _ Shared00.fact195 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1705 : Countable (sp0) :=
  propLogic54 _ _ _ Shared00.fact187 fact1636 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1706 : ¬(FirstCountableTopology (sp0)) :=
  propLogic39 _ _ _ Shared00.fact200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1707 : ¬(SecondCountableTopology (sp0)) :=
  propLogic39 _ _ _ Shared00.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1708 : BaireSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact142 fact1641 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1709 : T0Space (sp0) :=
  propLogic54 _ _ _ Shared00.fact238 fact1642 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1710 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1711 : ¬(T1Space (sp1)) :=
  propLogic39 _ _ _ Shared01.fact90 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1712 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1713 : ¬(T2Space (sp1)) :=
  propLogic39 _ _ _ Shared01.fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1714 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact52 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1715 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact93 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1716 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact79 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1717 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic39 _ _ _ Shared01.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1718 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact71 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1719 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1720 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1721 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact41 fact1654 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1722 : CompactSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact28 fact1656 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1723 : LocallyCompactSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact65 fact1657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1724 : ¬(PrespectralSpace (sp1)) :=
  propLogic37 _ _ _ fact1658 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1725 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact22 fact1659 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1726 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact68 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1727 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact94 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1728 : ¬(Finite (sp1)) :=
  propLogic39 _ _ _ Shared01.fact56 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1729 : Countable (sp1) :=
  propLogic54 _ _ _ Shared01.fact49 fact1663 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1730 : ¬(FirstCountableTopology (sp1)) :=
  propLogic39 _ _ _ Shared01.fact59 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1731 : ¬(SecondCountableTopology (sp1)) :=
  propLogic39 _ _ _ Shared01.fact75 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1732 : BaireSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact12 fact1666 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1733 : T0Space (sp1) :=
  propLogic54 _ _ _ Shared01.fact89 fact1667 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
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
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact800, Shared02.fact802, Shared02.fact795, Shared02.fact803, Shared02.fact792, Shared02.fact804, fact79, Shared02.fact783, Shared02.fact798, Shared02.fact784, Shared02.fact786, Shared02.fact790, Shared02.fact788, Shared02.fact796, Shared02.fact789, Shared02.fact787, Shared02.fact797, Shared02.fact805, Shared02.fact793, Shared02.fact791, Shared02.fact794, Shared02.fact799, Shared02.fact785⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true Shared02.fact800) (dec_true Shared02.fact802) (dec_false Shared02.fact795) (dec_false Shared02.fact803) (dec_true Shared02.fact792) (dec_true Shared02.fact804) (dec_true fact79) (dec_false Shared02.fact783) (dec_false Shared02.fact798) (dec_false Shared02.fact784) (dec_false Shared02.fact786) (dec_false Shared02.fact790) (dec_true Shared02.fact788) (dec_false Shared02.fact796) (dec_false Shared02.fact789) (dec_false Shared02.fact787) (dec_false Shared02.fact797) (dec_false Shared02.fact805) (dec_false Shared02.fact793) (dec_false Shared02.fact791) (dec_false Shared02.fact794) (dec_false Shared02.fact799) (dec_false Shared02.fact785)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact801, realises23⟩
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact1159, Shared03.fact1163, fact125, fact126, Shared03.fact1156, fact127, fact128, fact129, fact130, fact131, fact132, Shared03.fact1150, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true Shared03.fact1159) (dec_false Shared03.fact1163) (dec_false fact125) (dec_false fact126) (dec_true Shared03.fact1156) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true Shared03.fact1150) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact1162, realises30⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact158, fact159, fact160, fact161, fact163, fact164, fact166, fact167, fact169, fact170, fact171, fact172, fact173, fact175, fact177, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact145) (dec_true fact147) (dec_false fact149) (dec_false fact151) (dec_true fact153) (dec_true fact155) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact177) (dec_false fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact181, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact182, fact183, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact182) (dec_true fact183) (dec_true fact185) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact207, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact231, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact255, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact279, realises83⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact303, realises93⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact327, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact328, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact328) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_true fact343) (dec_true fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact354, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact378, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact402, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_true fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact426, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact427, fact428, fact429, fact430, fact432, fact434, fact436, fact437, fact440, fact442, fact444, fact446, fact448, fact450, fact452, fact454, fact456, fact457, fact458, fact460, fact462, fact464, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact432) (dec_true fact434) (dec_true fact436) (dec_false fact437) (dec_false fact440) (dec_false fact442) (dec_false fact444) (dec_false fact446) (dec_true fact448) (dec_false fact450) (dec_false fact452) (dec_false fact454) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact460) (dec_false fact462) (dec_false fact464) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact468, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact469, fact470, fact471, fact472, fact431, fact433, fact435, fact473, fact439, fact441, fact443, fact445, fact447, fact449, fact451, fact453, fact455, fact474, fact475, fact459, fact461, fact463, fact465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact431) (dec_true fact433) (dec_true fact435) (dec_false fact473) (dec_false fact439) (dec_false fact441) (dec_false fact443) (dec_false fact445) (dec_true fact447) (dec_false fact449) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_false fact474) (dec_false fact475) (dec_true fact459) (dec_false fact461) (dec_false fact463) (dec_false fact465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact467, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared00.fact1443, Shared00.fact1446, Shared00.fact1434, Shared00.fact1448, Shared00.fact1429, Shared00.fact1452, fact476, Shared00.fact1406, Shared00.fact1440, Shared00.fact1411, Shared00.fact1414, Shared00.fact1424, Shared00.fact1419, Shared00.fact1435, Shared00.fact1422, Shared00.fact1416, Shared00.fact1437, Shared00.fact1455, Shared00.fact1431, Shared00.fact1425, Shared00.fact1432, Shared00.fact1441, Shared00.fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true Shared00.fact1443) (dec_true Shared00.fact1446) (dec_false Shared00.fact1434) (dec_false Shared00.fact1448) (dec_true Shared00.fact1429) (dec_true Shared00.fact1452) (dec_true fact476) (dec_false Shared00.fact1406) (dec_false Shared00.fact1440) (dec_false Shared00.fact1411) (dec_false Shared00.fact1414) (dec_false Shared00.fact1424) (dec_true Shared00.fact1419) (dec_false Shared00.fact1435) (dec_false Shared00.fact1422) (dec_false Shared00.fact1416) (dec_false Shared00.fact1437) (dec_false Shared00.fact1455) (dec_false Shared00.fact1431) (dec_true Shared00.fact1425) (dec_false Shared00.fact1432) (dec_false Shared00.fact1441) (dec_false Shared00.fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, Shared00.fact1445, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact477, fact478, fact479, fact480, fact162, fact481, fact165, fact482, fact168, fact483, fact484, fact485, fact486, fact174, fact176, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact144) (dec_true fact146) (dec_false fact148) (dec_false fact150) (dec_true fact152) (dec_true fact154) (dec_false fact156) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact162) (dec_false fact481) (dec_false fact165) (dec_false fact482) (dec_true fact168) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_false fact174) (dec_false fact176) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact180, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact495, fact497, fact500, fact501, fact506, fact507, fact509, fact511, fact512, fact516, fact517, fact521, fact522, fact523, fact524, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact487) (dec_true fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_true fact492) (dec_true fact493) (dec_false fact495) (dec_false fact497) (dec_false fact500) (dec_false fact501) (dec_false fact506) (dec_false fact507) (dec_false fact509) (dec_false fact511) (dec_true fact512) (dec_false fact516) (dec_false fact517) (dec_false fact521) (dec_true fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact526, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact527) (dec_true fact528) (dec_true fact529) (dec_false fact530) (dec_true fact531) (dec_true fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact550, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact574, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact576, fact578, fact579, fact580, fact582, fact584, fact586, fact588, fact590, fact592, fact594, fact596, fact597, fact599, fact601, fact603, fact605, fact606, fact608, fact610, fact612, fact614, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact576) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_true fact597) (dec_false fact599) (dec_false fact601) (dec_true fact603) (dec_false fact605) (dec_false fact606) (dec_false fact608) (dec_true fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact618, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact575, fact619, fact620, fact621, fact581, fact583, fact585, fact587, fact589, fact591, fact593, fact595, fact622, fact598, fact600, fact602, fact604, fact623, fact607, fact609, fact611, fact613, fact615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact575) (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_true fact581) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact593) (dec_false fact595) (dec_true fact622) (dec_false fact598) (dec_false fact600) (dec_true fact602) (dec_false fact604) (dec_false fact623) (dec_false fact607) (dec_true fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact617, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_true fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact647, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact671, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact672) (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact695, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared02.fact527, Shared02.fact519, fact184, Shared02.fact531, Shared02.fact520, Shared02.fact532, fact78, Shared02.fact495, Shared02.fact528, Shared02.fact499, Shared02.fact498, Shared02.fact518, Shared02.fact511, Shared02.fact512, Shared02.fact513, fact198, Shared02.fact526, Shared02.fact533, Shared02.fact523, Shared02.fact496, Shared02.fact494, Shared02.fact497, Shared02.fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared02.fact527) (dec_true Shared02.fact519) (dec_true fact184) (dec_false Shared02.fact531) (dec_true Shared02.fact520) (dec_true Shared02.fact532) (dec_true fact78) (dec_false Shared02.fact495) (dec_false Shared02.fact528) (dec_false Shared02.fact499) (dec_false Shared02.fact498) (dec_false Shared02.fact518) (dec_true Shared02.fact511) (dec_false Shared02.fact512) (dec_false Shared02.fact513) (dec_true fact198) (dec_false Shared02.fact526) (dec_false Shared02.fact533) (dec_false Shared02.fact523) (dec_true Shared02.fact496) (dec_false Shared02.fact494) (dec_false Shared02.fact497) (dec_false Shared02.fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared02.fact530, realises192⟩
-- 10000000000101010000100: sum(plane, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness280 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises280 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  Core.mk_realises 1091585 (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact719, realises280⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_false fact742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact743, realises343⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact767, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact769, fact772, fact773, fact774, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact784, fact786, fact788, fact790, fact792, fact794, fact795, fact796, fact797, fact798, fact799, fact801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact769) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact784) (dec_true fact786) (dec_false fact788) (dec_false fact790) (dec_false fact792) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_true fact801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact803, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact805, fact807, fact808, fact809, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact819, fact821, fact823, fact825, fact827, fact829, fact830, fact831, fact832, fact833, fact834, fact836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact805) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact819) (dec_true fact821) (dec_false fact823) (dec_false fact825) (dec_false fact827) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact838, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact839, fact840, fact842, fact844, fact845, fact847, fact849, fact851, fact853, fact855, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact865, fact867, fact869, fact871, fact873, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact839) (dec_false fact840) (dec_false fact842) (dec_false fact844) (dec_true fact845) (dec_true fact847) (dec_true fact849) (dec_false fact851) (dec_false fact853) (dec_false fact855) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact865) (dec_false fact867) (dec_false fact869) (dec_false fact871) (dec_false fact873) (dec_true fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact875, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact804, fact806, fact841, fact843, fact810, fact846, fact848, fact850, fact852, fact854, fact856, fact818, fact820, fact822, fact824, fact826, fact828, fact864, fact866, fact868, fact870, fact872, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact804) (dec_true fact806) (dec_false fact841) (dec_false fact843) (dec_true fact810) (dec_true fact846) (dec_true fact848) (dec_false fact850) (dec_false fact852) (dec_false fact854) (dec_false fact856) (dec_false fact818) (dec_true fact820) (dec_false fact822) (dec_false fact824) (dec_false fact826) (dec_false fact828) (dec_false fact864) (dec_false fact866) (dec_false fact868) (dec_false fact870) (dec_false fact872) (dec_true fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact837, realises522⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact899, realises589⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact910, fact911, fact913, fact920, fact922, fact926, fact928, fact931, fact933, fact939, fact940, fact945, fact946, fact948, fact950, fact952, fact957, fact960, fact962, fact963, fact964, fact965, fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact910) (dec_true fact911) (dec_true fact913) (dec_false fact920) (dec_true fact922) (dec_true fact926) (dec_true fact928) (dec_false fact931) (dec_false fact933) (dec_false fact939) (dec_false fact940) (dec_false fact945) (dec_false fact946) (dec_false fact948) (dec_false fact950) (dec_true fact952) (dec_false fact957) (dec_false fact960) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact969, realises590⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact993, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1017, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_true fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1041, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1065, realises604⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1066) (dec_true fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070) (dec_true fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1090, realises605⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1114, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1115, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1115) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1139, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1140, fact1141, fact1142, fact1143, fact1144, fact1146, fact1148, fact1149, fact1151, fact1153, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1165, fact1167, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_true fact1146) (dec_true fact1148) (dec_false fact1149) (dec_false fact1151) (dec_false fact1153) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1165) (dec_false fact1167) (dec_false fact1169) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1171, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact768, fact771, fact1172, fact1173, fact775, fact1145, fact1147, fact1174, fact1150, fact1152, fact1154, fact783, fact785, fact787, fact789, fact791, fact793, fact1175, fact1176, fact1164, fact1166, fact1168, fact800⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact768) (dec_false fact771) (dec_false fact1172) (dec_false fact1173) (dec_true fact775) (dec_true fact1145) (dec_true fact1147) (dec_false fact1174) (dec_false fact1150) (dec_false fact1152) (dec_false fact1154) (dec_false fact783) (dec_true fact785) (dec_false fact787) (dec_false fact789) (dec_false fact791) (dec_false fact793) (dec_false fact1175) (dec_false fact1176) (dec_true fact1164) (dec_false fact1166) (dec_false fact1168) (dec_true fact800)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact802, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_true fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1200, realises692⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_true fact1205) (dec_true fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1224, realises712⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1248, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1272, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1296, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared03.fact420, Shared03.fact410, Shared03.fact416, Shared03.fact423, Shared03.fact411, Shared03.fact424, Shared03.fact419, fact494, fact496, fact499, fact498, fact505, Shared03.fact401, fact508, fact510, Shared03.fact400, fact515, Shared03.fact425, fact520, Shared03.fact409, Shared03.fact415, Shared03.fact418, Shared03.fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared03.fact420) (dec_true Shared03.fact410) (dec_false Shared03.fact416) (dec_false Shared03.fact423) (dec_true Shared03.fact411) (dec_true Shared03.fact424) (dec_true Shared03.fact419) (dec_false fact494) (dec_false fact496) (dec_false fact499) (dec_false fact498) (dec_false fact505) (dec_true Shared03.fact401) (dec_false fact508) (dec_false fact510) (dec_true Shared03.fact400) (dec_false fact515) (dec_false Shared03.fact425) (dec_false fact520) (dec_true Shared03.fact409) (dec_false Shared03.fact415) (dec_false Shared03.fact418) (dec_true Shared03.fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared03.fact422, realises724⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact909, fact908, fact912, fact919, fact921, fact925, fact927, fact930, fact932, fact938, fact937, fact944, fact1078, fact947, fact949, fact951, fact956, fact959, fact961, fact934, fact929, fact936, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact909) (dec_true fact908) (dec_true fact912) (dec_false fact919) (dec_true fact921) (dec_true fact925) (dec_true fact927) (dec_false fact930) (dec_false fact932) (dec_false fact938) (dec_false fact937) (dec_false fact944) (dec_true fact1078) (dec_false fact947) (dec_false fact949) (dec_true fact951) (dec_false fact956) (dec_false fact959) (dec_false fact961) (dec_true fact934) (dec_false fact929) (dec_false fact936) (dec_true fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact968, realises725⟩
-- 10000000000101000000101: sum(plane, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness757 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises757 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  Core.mk_realises 5253121 (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_false fact1318) (dec_true fact1319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow757 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1320, realises757⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1322, fact1324, fact1326, fact1328, Shared01.fact1387, Shared01.fact1399, Shared01.fact1395, fact1330, Shared01.fact1391, fact1332, fact1333, fact1335, Shared01.fact1385, fact1337, fact1339, Shared01.fact1383, fact1341, fact1343, fact1345, fact1347, Shared01.fact1389, Shared01.fact1393, Shared01.fact1381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1322) (dec_false fact1324) (dec_false fact1326) (dec_false fact1328) (dec_false Shared01.fact1387) (dec_false Shared01.fact1399) (dec_false Shared01.fact1395) (dec_false fact1330) (dec_true Shared01.fact1391) (dec_false fact1332) (dec_false fact1333) (dec_true fact1335) (dec_true Shared01.fact1385) (dec_true fact1337) (dec_false fact1339) (dec_false Shared01.fact1383) (dec_false fact1341) (dec_false fact1343) (dec_false fact1345) (dec_false fact1347) (dec_true Shared01.fact1389) (dec_false Shared01.fact1393) (dec_true Shared01.fact1381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared01.fact1397, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1321, fact1323, fact1325, fact1327, Shared02.fact1088, Shared02.fact1101, Shared02.fact1098, fact1329, Shared02.fact1096, fact1331, fact1348, fact1334, Shared02.fact1087, fact1336, fact1338, Shared02.fact1083, fact1340, fact1342, fact1344, fact1346, Shared02.fact1091, Shared02.fact1097, Shared02.fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1321) (dec_false fact1323) (dec_false fact1325) (dec_false fact1327) (dec_false Shared02.fact1088) (dec_false Shared02.fact1101) (dec_false Shared02.fact1098) (dec_false fact1329) (dec_true Shared02.fact1096) (dec_false fact1331) (dec_true fact1348) (dec_true fact1334) (dec_true Shared02.fact1087) (dec_true fact1336) (dec_false fact1338) (dec_false Shared02.fact1083) (dec_false fact1340) (dec_false fact1342) (dec_false fact1344) (dec_false fact1346) (dec_true Shared02.fact1091) (dec_false Shared02.fact1097) (dec_true Shared02.fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared02.fact1100, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_true fact1371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1372, realises802⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_true fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1396, realises826⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1397, fact1398, fact1399, fact1400, Shared03.fact1309, Shared03.fact1330, Shared03.fact1326, fact1401, Shared03.fact1317, fact1402, fact1403, fact1404, Shared03.fact1306, fact1405, fact1406, Shared03.fact1303, fact1407, fact1408, fact1409, fact1410, Shared03.fact1313, Shared03.fact1322, Shared03.fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false Shared03.fact1309) (dec_false Shared03.fact1330) (dec_false Shared03.fact1326) (dec_false fact1401) (dec_true Shared03.fact1317) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404) (dec_true Shared03.fact1306) (dec_true fact1405) (dec_false fact1406) (dec_true Shared03.fact1303) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true Shared03.fact1313) (dec_false Shared03.fact1322) (dec_true Shared03.fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, Shared03.fact1328, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_false fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_true fact1433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1434, realises847⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1438, fact1443, fact1449, fact1447, fact1450, fact1452, fact1451, fact1437, fact1455, fact1453, fact1454, fact1457, fact1460, fact1456, fact1461, fact1462, fact1463, fact1468, fact1445, fact1441, fact1444, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1438) (dec_false fact1443) (dec_false fact1449) (dec_false fact1447) (dec_true fact1450) (dec_true fact1452) (dec_true fact1451) (dec_true fact1437) (dec_true fact1455) (dec_true fact1453) (dec_true fact1454) (dec_true fact1457) (dec_false fact1460) (dec_true fact1456) (dec_true fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1468) (dec_false fact1445) (dec_false fact1441) (dec_true fact1444) (dec_false fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1436, realises862⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1471, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1471) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1495, realises906⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_true fact1500) (dec_true fact1501) (dec_true fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1519, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared03.fact1158, Shared01.fact678, Shared01.fact651, Shared01.fact650, Shared03.fact1155, Shared01.fact679, Shared01.fact674, Shared02.fact144, Shared02.fact218, Shared02.fact153, Shared02.fact159, Shared03.fact1149, Shared02.fact168, Shared01.fact667, Shared02.fact171, Shared01.fact652, Shared02.fact214, Shared01.fact680, Shared02.fact203, Shared02.fact190, Shared01.fact666, Shared01.fact672, Shared01.fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared03.fact1158) (dec_true Shared01.fact678) (dec_true Shared01.fact651) (dec_true Shared01.fact650) (dec_true Shared03.fact1155) (dec_true Shared01.fact679) (dec_true Shared01.fact674) (dec_false Shared02.fact144) (dec_false Shared02.fact218) (dec_false Shared02.fact153) (dec_false Shared02.fact159) (dec_true Shared03.fact1149) (dec_false Shared02.fact168) (dec_true Shared01.fact667) (dec_false Shared02.fact171) (dec_true Shared01.fact652) (dec_false Shared02.fact214) (dec_false Shared01.fact680) (dec_false Shared02.fact203) (dec_false Shared02.fact190) (dec_true Shared01.fact666) (dec_true Shared01.fact672) (dec_true Shared01.fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared03.fact1161, realises972⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_true fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1543, realises983⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact1270, fact1545, fact1546, fact1547, Shared03.fact1267, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, Shared03.fact1258, fact1556, fact1561, fact1563, fact1567, fact1570, fact1571, fact1572, Shared03.fact1264, fact1573, fact1574, fact1575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false Shared03.fact1270) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false Shared03.fact1267) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true Shared03.fact1258) (dec_false fact1556) (dec_true fact1561) (dec_false fact1563) (dec_true fact1567) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true Shared03.fact1264) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1275, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1601, fact1606, fact1607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_true fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_true fact1601) (dec_true fact1606) (dec_false fact1607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1608, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1623, fact1624, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1623) (dec_false fact1624) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630) (dec_false fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1642, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_true fact1656) (dec_true fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1667, realises1132⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨Shared03.fact1271, Shared03.fact1277, fact1668, fact1669, Shared03.fact1268, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, Shared03.fact1259, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, Shared03.fact1265, fact1683, fact1684, fact1685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false Shared03.fact1271) (dec_false Shared03.fact1277) (dec_false fact1668) (dec_false fact1669) (dec_false Shared03.fact1268) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true Shared03.fact1259) (dec_false fact1676) (dec_true fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true Shared03.fact1265) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, Shared03.fact1276, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_true fact1705) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1709, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723) (dec_false fact1724) (dec_true fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1733, realises1147⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
