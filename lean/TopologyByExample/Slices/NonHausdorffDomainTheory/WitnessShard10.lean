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
private noncomputable abbrev sp4 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp5 := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp6 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp7 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp8 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp9 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp10 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp11 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp12 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp16 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp17 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp18 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp19 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp20 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp21 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp22 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp23 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp25 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp26 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp27 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp32 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp33 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp34 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp37 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp40 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp41 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp42 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp43 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp44 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp48 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp49 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp50 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp53 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp54 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp55 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp56 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp57 := (OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)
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
private theorem fact0 : T1Space (OnePoint ℚ) :=
  propLogic40 _ _ Shared03.fact491 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
private theorem fact2 : TopologyByExample.TDSpace (sp37) :=
  propLogic14 _ _ _ fact1 Shared02.fact818 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T1Space (sp37)) :=
  propLogic5 _ _ _ Shared02.fact822 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic5 _ _ _ Shared02.fact807 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic89 _ _ _ Shared03.fact474 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
private theorem fact6 : ¬(T2Space (sp37)) :=
  propLogic10 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic5 _ _ _ Shared02.fact800 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic5 _ _ _ Shared02.fact825 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic5 _ _ _ Shared02.fact817 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact11 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic10 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic27 _ _ _ fact1 fact11 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic10 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
private theorem fact16 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic20 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact17 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic35 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
private theorem fact18 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic10 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic10 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic88 _ _ _ _ _ _ _ _ _ _ Shared03.fact52 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact22 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared03.fact475 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact23 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic0 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact24 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic10 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : CompactSpace (OnePoint ℚ) :=
  propLogic8 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
private theorem fact26 : CompactSpace (sp37) :=
  propLogic14 _ _ _ fact25 Shared02.fact790 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic10 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact29 : ¬(PrespectralSpace (sp37)) :=
  propLogic10 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic5 _ _ _ Shared02.fact788 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic18 _ _ Shared03.fact502 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℚ)))
private theorem fact32 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic10 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic87 _ _ _ _ Shared03.fact491 Shared03.fact474 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
private theorem fact34 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic20 _ _ fact33 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
private theorem fact35 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic10 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(Finite (OnePoint ℚ)) :=
  propLogic39 _ _ Shared03.fact908 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
private theorem fact37 : ¬(Finite (sp37)) :=
  propLogic10 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(Countable (sp37)) :=
  propLogic5 _ _ _ Shared02.fact799 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(FirstCountableTopology (sp37)) :=
  propLogic10 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(SecondCountableTopology (sp37)) :=
  propLogic10 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared03.fact879 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact42 : ¬(BaireSpace (sp37)) :=
  propLogic10 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : T0Space (OnePoint ℚ) :=
  propLogic40 _ _ Shared03.fact512 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
private theorem fact44 : T0Space (sp37) :=
  propLogic14 _ _ _ fact43 Shared02.fact820 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : TopologyByExample.TDSpace (sp35) :=
  propLogic15 _ _ _ fact1 Shared01.fact701 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(T1Space (sp35)) :=
  propLogic6 _ _ _ Shared01.fact704 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic6 _ _ _ Shared01.fact696 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : ¬(T2Space (sp35)) :=
  propLogic1 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact49 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
private theorem fact50 : TopologyByExample.DSpace (sp35) :=
  propLogic15 _ _ _ fact49 Shared01.fact694 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact51 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic6 _ _ _ Shared01.fact706 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact52 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic6 _ _ _ Shared01.fact698 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact53 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic1 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact54 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic1 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact55 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic1 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact56 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic1 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact57 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic1 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact58 : CompactSpace (sp35) :=
  propLogic15 _ _ _ fact25 Shared01.fact688 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact59 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic1 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact60 : ¬(PrespectralSpace (sp35)) :=
  propLogic1 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact61 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic6 _ _ _ Shared01.fact686 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact62 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic1 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic1 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact64 : ¬(Finite (sp35)) :=
  propLogic1 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact65 : ¬(Countable (sp35)) :=
  propLogic6 _ _ _ Shared01.fact693 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact66 : ¬(FirstCountableTopology (sp35)) :=
  propLogic1 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact67 : ¬(SecondCountableTopology (sp35)) :=
  propLogic1 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact68 : ¬(BaireSpace (sp35)) :=
  propLogic1 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact69 : T0Space (sp35) :=
  propLogic15 _ _ _ fact43 Shared01.fact702 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact70 : TopologyByExample.TDSpace (sp38) :=
  propLogic15 _ _ _ fact1 Shared03.fact775 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T1Space (sp38) :=
  propLogic15 _ _ _ fact0 Shared03.fact777 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact73 : ¬(T2Space (sp38)) :=
  propLogic1 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact74 : TopologyByExample.DSpace (sp38) :=
  propLogic15 _ _ _ fact49 Shared03.fact766 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact75 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact779 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact774 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic1 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic1 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic1 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic1 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic1 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : CompactSpace (sp38) :=
  propLogic15 _ _ _ fact25 Shared03.fact761 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic1 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : ¬(PrespectralSpace (sp38)) :=
  propLogic1 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact759 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic1 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic1 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact88 : ¬(Finite (sp38)) :=
  propLogic1 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact89 : ¬(Countable (sp38)) :=
  propLogic6 _ _ _ Shared03.fact764 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact90 : ¬(FirstCountableTopology (sp38)) :=
  propLogic1 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact91 : ¬(SecondCountableTopology (sp38)) :=
  propLogic1 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact92 : ¬(BaireSpace (sp38)) :=
  propLogic1 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : T0Space (sp38) :=
  propLogic15 _ _ _ fact43 Shared03.fact776 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact94 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic1 _ _ _ Shared03.fact616 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact95 : ¬(T1Space (sp23)) :=
  propLogic1 _ _ _ Shared02.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nonempty (OnePoint ℚ) := by
  have h191 : Nonempty (OnePoint ℚ) := inferInstance
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition97 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h193 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h193
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h192 : Nonempty (OnePoint ℚ) := condition96
  have _h194 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic78 _ _ _ Shared03.fact557 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic6 _ _ _ fact98 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact100 : ¬(T2Space (sp54)) :=
  have _h199 : Nonempty (OnePoint ℚ) := condition96
  have _h200 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact578 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact101 : ¬(T2Space (sp23)) :=
  propLogic6 _ _ _ fact100 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact102 : TopologyByExample.DSpace (sp54) :=
  propLogic13 _ _ _ fact49 Shared03.fact765 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact103 : TopologyByExample.DSpace (sp23) :=
  propLogic15 _ _ _ Shared02.fact691 fact102 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact104 : TopologyByExample.SoberSpace (sp54) :=
  propLogic13 _ _ _ fact21 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic11 _ _ fact104 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic15 _ _ _ Shared03.fact593 fact105 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact107 : TopologyByExample.SoberSpace (sp23) :=
  propLogic15 _ _ _ Shared03.fact592 fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h217 : Nonempty (OnePoint ℚ) := condition96
  have _h218 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact520 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact109 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic6 _ _ _ fact108 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact110 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h223 : Nonempty (OnePoint ℚ) := condition96
  have _h224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic52 _ _ _ _ _ Shared03.fact562 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact111 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic6 _ _ _ fact110 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact112 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h229 : Nonempty (OnePoint ℚ) := condition96
  have _h230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact525 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic6 _ _ _ fact112 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h235 : Nonempty (OnePoint ℚ) := condition96
  have _h236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact524 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic6 _ _ _ fact114 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  have _h241 : Nonempty (OnePoint ℚ) := condition96
  have _h242 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic4 _ _ _ fact23 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic6 _ _ _ fact116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact118 : CompactSpace (sp54) :=
  propLogic13 _ _ _ fact25 Shared03.fact537 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact119 : CompactSpace (sp23) :=
  propLogic15 _ _ _ Shared03.fact598 fact118 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact120 : ¬(LocallyCompactSpace (sp54)) :=
  have _h251 : Nonempty (OnePoint ℚ) := condition96
  have _h252 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic47 _ _ _ fact22 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact121 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic6 _ _ _ fact120 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact122 : ¬(PrespectralSpace (sp54)) :=
  have _h257 : Nonempty (OnePoint ℚ) := condition96
  have _h258 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic4 _ _ _ fact28 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact123 : ¬(PrespectralSpace (sp23)) :=
  propLogic6 _ _ _ fact122 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact124 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h263 : Nonempty (OnePoint ℚ) := condition96
  have _h264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic9 _ _ _ _ _ Shared03.fact534 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic6 _ _ _ fact124 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h269 : Nonempty (OnePoint ℚ) := condition96
  have _h270 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact560 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact127 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic6 _ _ _ fact126 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact128 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h275 : Nonempty (OnePoint ℚ) := condition96
  have _h276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact518 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact129 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic6 _ _ _ fact128 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact130 : ¬(Finite (sp54)) :=
  have _h281 : Nonempty (OnePoint ℚ) := condition96
  have _h282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact551 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact131 : ¬(Finite (sp23)) :=
  propLogic6 _ _ _ fact130 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact132 : ¬(Countable (sp54)) :=
  have _h287 : Nonempty (OnePoint ℚ) := condition96
  have _h288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact547 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact133 : ¬(Countable (sp23)) :=
  propLogic6 _ _ _ fact132 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact134 : ¬(FirstCountableTopology (sp54)) :=
  have _h293 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic18 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact135 : ¬(FirstCountableTopology (sp23)) :=
  propLogic6 _ _ _ fact134 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact136 : ¬(SecondCountableTopology (sp54)) :=
  have _h298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic18 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact137 : ¬(SecondCountableTopology (sp23)) :=
  propLogic6 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact138 : ¬(BaireSpace (sp54)) :=
  have _h303 : Nonempty (OnePoint ℚ) := condition96
  have _h304 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic46 _ _ _ _ _ _ _ fact41 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact139 : ¬(BaireSpace (sp23)) :=
  propLogic6 _ _ _ fact138 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact140 : T0Space (sp54) :=
  propLogic13 _ _ _ fact43 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact141 : T0Space (sp23) :=
  propLogic15 _ _ _ Shared03.fact618 fact140 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact142 : TopologyByExample.TDSpace (sp54) :=
  propLogic13 _ _ _ fact1 Shared03.fact572 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact143 : TopologyByExample.TDSpace (sp29) :=
  propLogic16 _ _ fact142 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition144 : Nonempty (sp54) := by
  have h317 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h317
  have h318 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h318
  have h316 : Nonempty (sp54) := inferInstance
  exact h316
private theorem fact145 : ¬(T1Space (sp29)) :=
  have _h319 : Nonempty (sp54) := condition144
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact146 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h322 : Nonempty (sp54) := condition144
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact147 : ¬(T2Space (sp29)) :=
  have _h325 : Nonempty (sp54) := condition144
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact148 : TopologyByExample.DSpace (sp29) :=
  propLogic16 _ _ fact102 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact149 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic16 _ _ fact105 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact150 : TopologyByExample.SoberSpace (sp29) :=
  propLogic16 _ _ fact104 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact151 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic7 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic7 _ _ fact110 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact153 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic7 _ _ fact112 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact154 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic7 _ _ fact114 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact155 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic7 _ _ fact116 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact156 : CompactSpace (sp29) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact157 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic7 _ _ fact120 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact158 : ¬(PrespectralSpace (sp29)) :=
  propLogic7 _ _ fact122 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact159 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic7 _ _ fact124 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact160 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic7 _ _ fact126 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h354 : Nonempty (sp54) := condition144
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact162 : ¬(Finite (sp29)) :=
  propLogic7 _ _ fact130 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact163 : ¬(Countable (sp29)) :=
  propLogic7 _ _ fact132 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact164 : ¬(FirstCountableTopology (sp29)) :=
  propLogic7 _ _ fact134 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact165 : ¬(SecondCountableTopology (sp29)) :=
  propLogic7 _ _ fact136 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact166 : ¬(BaireSpace (sp29)) :=
  propLogic7 _ _ fact138 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact167 : T0Space (sp29) :=
  propLogic16 _ _ fact140 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact168 : T1Space (sp54) :=
  propLogic13 _ _ _ fact0 Shared03.fact517 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : TopologyByExample.TDSpace (sp20) :=
  propLogic42 _ _ _ Shared02.fact406 Shared00.fact195 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : TopologyByExample.TDSpace (sp16) :=
  propLogic15 _ _ _ Shared01.fact498 fact169 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact171 : T1Space (sp20) :=
  propLogic42 _ _ _ Shared02.fact400 Shared00.fact155 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : T1Space (sp16) :=
  propLogic15 _ _ _ Shared01.fact501 fact171 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact173 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic4 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact174 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic6 _ _ _ fact173 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact175 : ¬(T2Space (sp20)) :=
  propLogic17 _ _ _ Shared00.fact200 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact176 : ¬(T2Space (sp16)) :=
  propLogic6 _ _ _ fact175 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact177 : TopologyByExample.DSpace (sp20) :=
  propLogic42 _ _ _ Shared02.fact401 Shared00.fact184 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact178 : TopologyByExample.DSpace (sp16) :=
  propLogic15 _ _ _ Shared01.fact484 fact177 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact179 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic42 _ _ _ Shared02.fact409 Shared00.fact182 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact180 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic15 _ _ _ Shared01.fact502 fact179 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact198 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact182 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic6 _ _ _ fact181 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact183 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic1 _ _ _ Shared01.fact494 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic1 _ _ _ Shared01.fact463 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic1 _ _ _ Shared01.fact472 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact187 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact183 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact188 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic6 _ _ _ fact187 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact189 : ¬(CompactSpace (sp16)) :=
  propLogic1 _ _ _ Shared01.fact476 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact190 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact191 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic6 _ _ _ fact190 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact192 : ¬(PrespectralSpace (sp16)) :=
  propLogic1 _ _ _ Shared01.fact477 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic42 _ _ _ Shared02.fact396 Shared00.fact175 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact194 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic15 _ _ _ Shared01.fact475 fact193 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic1 _ _ _ Shared01.fact492 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic1 _ _ _ Shared01.fact503 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact197 : ¬(Finite (sp16)) :=
  propLogic1 _ _ _ Shared01.fact486 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact198 : ¬(Countable (sp16)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact199 : ¬(FirstCountableTopology (sp20)) :=
  propLogic17 _ _ _ Shared00.fact188 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact200 : ¬(FirstCountableTopology (sp16)) :=
  propLogic6 _ _ _ fact199 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact201 : ¬(SecondCountableTopology (sp20)) :=
  propLogic17 _ _ _ Shared00.fact197 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact202 : ¬(SecondCountableTopology (sp16)) :=
  propLogic6 _ _ _ fact201 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact203 : ¬(BaireSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact172 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact204 : ¬(BaireSpace (sp16)) :=
  propLogic6 _ _ _ fact203 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact205 : T0Space (sp20) :=
  propLogic42 _ _ _ Shared02.fact407 Shared00.fact199 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact206 : T0Space (sp16) :=
  propLogic15 _ _ _ Shared01.fact500 fact205 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp20)))
private theorem fact207 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact498 fact1 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact208 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact501 fact0 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact209 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact52 Shared03.fact33 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact210 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact474 fact209 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact211 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact212 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact484 fact49 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact213 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ Shared03.fact52 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact214 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact502 fact213 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact215 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact497 fact21 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact216 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact218 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact219 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact220 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact221 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic10 _ _ _ Shared01.fact476 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact222 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact223 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact224 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic86 _ _ _ _ _ _ _ _ _ _ Shared03.fact52 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact225 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact475 fact224 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact226 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact227 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact228 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact36 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact229 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic10 _ _ _ Shared01.fact482 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact230 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact231 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact232 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact41 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact233 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared01.fact500 fact43 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact234 : TopologyByExample.TDSpace (sp47) :=
  propLogic42 _ _ _ fact1 Shared03.fact571 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact235 : ¬(T1Space (sp47)) :=
  propLogic17 _ _ _ Shared03.fact576 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact236 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact610 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact237 : ¬(T2Space (sp47)) :=
  propLogic17 _ _ _ Shared03.fact621 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact238 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact549 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact239 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact568 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact240 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact241 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic4 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact242 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact606 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact243 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic4 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact244 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic4 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact245 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic4 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact246 : CompactSpace (sp47) :=
  propLogic42 _ _ _ fact25 Shared03.fact536 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact247 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic4 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact248 : ¬(PrespectralSpace (sp47)) :=
  propLogic4 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact249 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic42 _ _ _ fact224 Shared00.fact130 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact250 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic4 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact629 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact252 : ¬(Finite (sp47)) :=
  propLogic17 _ _ _ Shared03.fact607 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact253 : ¬(Countable (sp47)) :=
  propLogic17 _ _ _ Shared03.fact603 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact254 : ¬(FirstCountableTopology (sp47)) :=
  propLogic4 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact255 : ¬(SecondCountableTopology (sp47)) :=
  propLogic17 _ _ _ Shared03.fact565 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact256 : ¬(BaireSpace (sp47)) :=
  propLogic4 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact257 : T0Space (sp47) :=
  propLogic42 _ _ _ fact43 Shared03.fact567 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact258 : TopologyByExample.TDSpace (sp69) :=
  propLogic14 _ _ _ fact1 Shared03.fact456 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact259 : T1Space (sp69) :=
  propLogic14 _ _ _ fact0 Shared03.fact426 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact260 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic5 _ _ _ Shared02.fact248 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact261 : ¬(T2Space (sp69)) :=
  propLogic5 _ _ _ Shared02.fact252 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact262 : TopologyByExample.DSpace (sp69) :=
  propLogic14 _ _ _ fact49 Shared03.fact427 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact263 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact428 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact264 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact429 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact265 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic5 _ _ _ Shared03.fact424 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact266 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact457 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact431 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact268 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact430 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact269 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic10 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact270 : CompactSpace (sp69) :=
  propLogic14 _ _ _ fact25 Shared03.fact760 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact271 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic10 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact272 : ¬(PrespectralSpace (sp69)) :=
  propLogic10 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact273 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic14 _ _ _ fact224 Shared03.fact437 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact274 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic10 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic5 _ _ _ Shared02.fact254 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact276 : ¬(Finite (sp69)) :=
  propLogic5 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact277 : ¬(Countable (sp69)) :=
  propLogic5 _ _ _ Shared03.fact446 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact278 : ¬(FirstCountableTopology (sp69)) :=
  propLogic5 _ _ _ Shared03.fact423 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact279 : ¬(SecondCountableTopology (sp69)) :=
  propLogic5 _ _ _ Shared03.fact449 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact280 : ¬(BaireSpace (sp69)) :=
  propLogic10 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact281 : T0Space (sp69) :=
  propLogic14 _ _ _ fact43 Shared03.fact462 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact282 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic10 _ _ _ Shared03.fact616 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact283 : ¬(T1Space (sp60)) :=
  propLogic10 _ _ _ Shared02.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact284 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic10 _ _ _ Shared02.fact837 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact285 : ¬(T2Space (sp60)) :=
  propLogic5 _ _ _ fact5 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact286 : TopologyByExample.DSpace (sp60) :=
  propLogic14 _ _ _ Shared02.fact691 fact49 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact287 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic14 _ _ _ Shared03.fact593 fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact288 : TopologyByExample.SoberSpace (sp60) :=
  propLogic14 _ _ _ Shared03.fact592 fact21 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact289 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic5 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic5 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact291 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic5 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact292 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic5 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact293 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic5 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact294 : CompactSpace (sp60) :=
  propLogic14 _ _ _ Shared03.fact598 fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact295 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic5 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact296 : ¬(PrespectralSpace (sp60)) :=
  propLogic5 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact297 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic14 _ _ _ Shared02.fact886 fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact298 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic5 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic5 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact300 : ¬(Finite (sp60)) :=
  propLogic5 _ _ _ fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact301 : ¬(Countable (sp60)) :=
  propLogic10 _ _ _ Shared02.fact832 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact302 : ¬(FirstCountableTopology (sp60)) :=
  propLogic5 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact303 : ¬(SecondCountableTopology (sp60)) :=
  propLogic5 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact304 : ¬(BaireSpace (sp60)) :=
  propLogic5 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact305 : T0Space (sp60) :=
  propLogic14 _ _ _ Shared03.fact618 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact306 : TopologyByExample.TDSpace (sp53) :=
  propLogic14 _ _ _ Shared01.fact498 Shared01.fact21 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact307 : T1Space (sp53) :=
  propLogic14 _ _ _ Shared01.fact501 Shared03.fact242 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact308 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic5 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact309 : ¬(T2Space (sp53)) :=
  propLogic5 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact310 : TopologyByExample.DSpace (sp53) :=
  propLogic14 _ _ _ Shared01.fact484 Shared03.fact786 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact311 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic5 _ _ _ Shared03.fact229 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact312 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic5 _ _ _ Shared03.fact230 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact313 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic5 _ _ _ Shared03.fact142 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact314 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic5 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact315 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic5 _ _ _ Shared03.fact149 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact316 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic5 _ _ _ Shared03.fact148 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact317 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact184 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact318 : ¬(CompactSpace (sp53)) :=
  propLogic10 _ _ _ Shared01.fact476 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact319 : LocallyCompactSpace (sp53) :=
  propLogic14 _ _ _ Shared01.fact490 Shared03.fact183 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact320 : ¬(PrespectralSpace (sp53)) :=
  propLogic10 _ _ _ Shared01.fact477 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact321 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic14 _ _ _ Shared01.fact475 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact322 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic10 _ _ _ Shared01.fact492 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact323 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic5 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact324 : ¬(Finite (sp53)) :=
  propLogic5 _ _ _ Shared03.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact325 : ¬(Countable (sp53)) :=
  propLogic10 _ _ _ Shared01.fact482 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact326 : ¬(FirstCountableTopology (sp53)) :=
  propLogic5 _ _ _ Shared03.fact141 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact327 : ¬(SecondCountableTopology (sp53)) :=
  propLogic5 _ _ _ Shared03.fact225 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact328 : ¬(BaireSpace (sp53)) :=
  propLogic5 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact329 : T0Space (sp53) :=
  propLogic14 _ _ _ Shared01.fact500 Shared03.fact243 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact330 : TopologyByExample.TDSpace (sp28) :=
  propLogic16 _ _ fact306 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition331 : Nonempty ℝ := by
  have h697 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition332 : Nonempty (ℝ × ℝ) := by
  have h698 : Nonempty ℝ := condition331
  let : Nonempty ℝ := h698
  have h699 : Nonempty ℝ := condition331
  let : Nonempty ℝ := h699
  have h696 : Nonempty (ℝ × ℝ) := inferInstance
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition333 : Nonempty (sp53) := by
  have h700 : Nonempty (ℝ × ℝ) := condition332
  let : Nonempty (ℝ × ℝ) := h700
  have h695 : Nonempty (sp53) := inferInstance
  exact h695
private theorem fact334 : ¬(T1Space (sp28)) :=
  have _h701 : Nonempty (sp53) := condition333
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact335 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h704 : Nonempty (sp53) := condition333
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact336 : ¬(T2Space (sp28)) :=
  have _h707 : Nonempty (sp53) := condition333
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact337 : TopologyByExample.DSpace (sp28) :=
  propLogic16 _ _ fact310 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic7 _ _ fact311 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact339 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic7 _ _ fact312 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact340 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic7 _ _ fact313 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact341 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic7 _ _ fact314 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact342 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic7 _ _ fact315 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact343 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic7 _ _ fact316 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact344 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic16 _ _ fact317 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact345 : CompactSpace (sp28) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact346 : LocallyCompactSpace (sp28) :=
  propLogic16 _ _ fact319 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact347 : ¬(PrespectralSpace (sp28)) :=
  propLogic7 _ _ fact320 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact348 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic16 _ _ fact321 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact349 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic7 _ _ fact322 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact350 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h736 : Nonempty (sp53) := condition333
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact351 : ¬(Finite (sp28)) :=
  propLogic7 _ _ fact324 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact352 : ¬(Countable (sp28)) :=
  propLogic7 _ _ fact325 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact353 : ¬(FirstCountableTopology (sp28)) :=
  propLogic7 _ _ fact326 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact354 : ¬(SecondCountableTopology (sp28)) :=
  propLogic7 _ _ fact327 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact355 : ¬(BaireSpace (sp28)) :=
  propLogic7 _ _ fact328 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact356 : T0Space (sp28) :=
  propLogic16 _ _ fact329 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact357 : TopologyByExample.TDSpace (sp30) :=
  propLogic14 _ _ _ fact1 Shared03.fact864 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact358 : ¬(T1Space (sp30)) :=
  propLogic5 _ _ _ Shared03.fact868 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic5 _ _ _ Shared03.fact853 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : ¬(T2Space (sp30)) :=
  propLogic10 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact361 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic5 _ _ _ Shared03.fact850 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic5 _ _ _ Shared03.fact871 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic5 _ _ _ Shared03.fact863 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic10 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact365 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic10 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic10 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic10 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic10 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : CompactSpace (sp30) :=
  propLogic14 _ _ _ fact25 Shared03.fact845 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic10 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(PrespectralSpace (sp30)) :=
  propLogic10 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic5 _ _ _ Shared03.fact843 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic10 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic10 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(Finite (sp30)) :=
  propLogic10 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : Countable (sp30) :=
  propLogic14 _ _ _ fact15 Shared03.fact849 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(FirstCountableTopology (sp30)) :=
  propLogic10 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(SecondCountableTopology (sp30)) :=
  propLogic10 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(BaireSpace (sp30)) :=
  propLogic10 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : T0Space (sp30) :=
  propLogic14 _ _ _ fact43 Shared03.fact866 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : TopologyByExample.TDSpace (sp34) :=
  propLogic15 _ _ _ fact1 Shared03.fact745 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact382 : ¬(T1Space (sp34)) :=
  propLogic6 _ _ _ Shared03.fact748 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact383 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic6 _ _ _ Shared03.fact735 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact384 : ¬(T2Space (sp34)) :=
  propLogic1 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact385 : TopologyByExample.DSpace (sp34) :=
  propLogic15 _ _ _ fact49 Shared03.fact727 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact386 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic6 _ _ _ Shared03.fact751 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact387 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic6 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact388 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic1 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact389 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic1 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact390 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic1 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact391 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic1 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact392 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic1 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact393 : CompactSpace (sp34) :=
  propLogic15 _ _ _ fact25 Shared03.fact719 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact394 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic1 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact395 : ¬(PrespectralSpace (sp34)) :=
  propLogic1 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact396 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic6 _ _ _ Shared03.fact717 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact397 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic1 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic1 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact399 : ¬(Finite (sp34)) :=
  propLogic1 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact400 : Countable (sp34) :=
  propLogic15 _ _ _ fact15 Shared03.fact725 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact401 : ¬(FirstCountableTopology (sp34)) :=
  propLogic1 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact402 : ¬(SecondCountableTopology (sp34)) :=
  propLogic1 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact403 : ¬(BaireSpace (sp34)) :=
  propLogic1 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact404 : T0Space (sp34) :=
  propLogic15 _ _ _ fact43 Shared03.fact746 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact405 : TopologyByExample.TDSpace (sp21) :=
  propLogic14 _ _ _ fact1 Shared00.fact968 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact406 : T1Space (sp21) :=
  propLogic14 _ _ _ fact0 Shared00.fact971 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic5 _ _ _ Shared00.fact960 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact408 : ¬(T2Space (sp21)) :=
  propLogic10 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact409 : TopologyByExample.DSpace (sp21) :=
  propLogic14 _ _ _ fact49 Shared00.fact957 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic5 _ _ _ Shared00.fact973 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic5 _ _ _ Shared00.fact966 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact412 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic10 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic10 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic10 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic10 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact416 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic10 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact417 : CompactSpace (sp21) :=
  propLogic14 _ _ _ fact25 Shared00.fact945 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact418 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic10 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact419 : ¬(PrespectralSpace (sp21)) :=
  propLogic10 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic5 _ _ _ Shared00.fact943 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic10 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic10 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact423 : ¬(Finite (sp21)) :=
  propLogic10 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact424 : Countable (sp21) :=
  propLogic14 _ _ _ fact15 Shared00.fact954 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact425 : ¬(FirstCountableTopology (sp21)) :=
  propLogic10 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact426 : ¬(SecondCountableTopology (sp21)) :=
  propLogic10 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact427 : ¬(BaireSpace (sp21)) :=
  propLogic10 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact428 : T0Space (sp21) :=
  propLogic14 _ _ _ fact43 Shared00.fact970 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact429 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic1 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact430 : ¬(T1Space (sp22)) :=
  propLogic1 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic1 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact432 : ¬(T2Space (sp22)) :=
  propLogic1 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact433 : TopologyByExample.DSpace (sp50) :=
  propLogic13 _ _ _ fact49 Shared03.fact726 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact434 : TopologyByExample.DSpace (sp22) :=
  propLogic15 _ _ _ Shared03.fact384 fact433 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact435 : TopologyByExample.SoberSpace (sp50) :=
  propLogic13 _ _ _ fact21 Shared02.fact387 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact436 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic11 _ _ fact435 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact437 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic15 _ _ _ Shared03.fact386 fact436 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact438 : TopologyByExample.SoberSpace (sp22) :=
  propLogic15 _ _ _ Shared03.fact385 fact435 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact439 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic1 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition440 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h919 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h919
private theorem fact441 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h918 : Nonempty (OnePoint ℚ) := condition96
  have _h920 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic21 _ _ _ _ _ fact13 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic6 _ _ _ fact441 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h925 : Nonempty (OnePoint ℚ) := condition96
  have _h926 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact18 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact444 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic6 _ _ _ fact443 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact445 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h931 : Nonempty (OnePoint ℚ) := condition96
  have _h932 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact17 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact446 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic6 _ _ _ fact445 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact447 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h937 : Nonempty (OnePoint ℚ) := condition96
  have _h938 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact23 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact448 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic6 _ _ _ fact447 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact449 : CompactSpace (sp50) :=
  propLogic13 _ _ _ fact25 Shared03.fact718 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact450 : CompactSpace (sp22) :=
  propLogic15 _ _ _ Shared03.fact165 fact449 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact451 : ¬(LocallyCompactSpace (sp50)) :=
  have _h947 : Nonempty (OnePoint ℚ) := condition96
  have _h948 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic47 _ _ _ fact22 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact452 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic6 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact453 : ¬(PrespectralSpace (sp50)) :=
  have _h953 : Nonempty (OnePoint ℚ) := condition96
  have _h954 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact28 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact454 : ¬(PrespectralSpace (sp22)) :=
  propLogic6 _ _ _ fact453 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact455 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h959 : Nonempty (OnePoint ℚ) := condition96
  have _h960 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic9 _ _ _ _ _ Shared03.fact716 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact456 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic6 _ _ _ fact455 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h965 : Nonempty (OnePoint ℚ) := condition96
  have _h966 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared03.fact737 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic6 _ _ _ fact457 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic1 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact460 : ¬(Finite (sp22)) :=
  propLogic1 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact461 : Countable (sp50) :=
  propLogic13 _ _ _ fact15 Shared03.fact724 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact462 : Countable (sp22) :=
  propLogic15 _ _ _ Shared03.fact192 fact461 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact463 : ¬(FirstCountableTopology (sp50)) :=
  have _h979 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic18 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact464 : ¬(FirstCountableTopology (sp22)) :=
  propLogic6 _ _ _ fact463 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact465 : ¬(SecondCountableTopology (sp50)) :=
  have _h984 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic18 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact466 : ¬(SecondCountableTopology (sp22)) :=
  propLogic6 _ _ _ fact465 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact467 : ¬(BaireSpace (sp50)) :=
  have _h989 : Nonempty (OnePoint ℚ) := condition96
  have _h990 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic46 _ _ _ _ _ _ _ fact41 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact468 : ¬(BaireSpace (sp22)) :=
  propLogic6 _ _ _ fact467 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact469 : T0Space (sp50) :=
  propLogic13 _ _ _ fact43 Shared03.fact743 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact470 : T0Space (sp22) :=
  propLogic15 _ _ _ Shared03.fact240 fact469 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact471 : TopologyByExample.TDSpace (sp50) :=
  propLogic13 _ _ _ fact1 Shared03.fact744 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact472 : ¬(T1Space (sp50)) :=
  have _h1000 : Nonempty (OnePoint ℚ) := condition96
  have _h1001 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared03.fact747 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact473 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1004 : Nonempty (OnePoint ℚ) := condition96
  have _h1005 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic78 _ _ _ Shared02.fact384 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact474 : ¬(T2Space (sp50)) :=
  have _h1008 : Nonempty (OnePoint ℚ) := condition96
  have _h1009 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared02.fact391 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact475 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h1012 : Nonempty (OnePoint ℚ) := condition96
  have _h1013 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact11 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact476 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1016 : Nonempty (OnePoint ℚ) := condition96
  have _h1017 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared02.fact394 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact477 : ¬(Finite (sp50)) :=
  have _h1020 : Nonempty (OnePoint ℚ) := condition96
  have _h1021 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared02.fact382 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact478 : TopologyByExample.TDSpace (sp57) :=
  propLogic42 _ _ _ fact1 Shared03.fact855 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact479 : T1Space (sp57) :=
  propLogic42 _ _ _ fact0 Shared03.fact854 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact480 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact481 : ¬(T2Space (sp57)) :=
  propLogic4 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact482 : TopologyByExample.DSpace (sp57) :=
  propLogic42 _ _ _ fact49 Shared03.fact883 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact483 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic42 _ _ _ fact213 Shared03.fact1260 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact484 : TopologyByExample.SoberSpace (sp57) :=
  propLogic42 _ _ _ fact21 Shared03.fact887 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact485 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic4 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact486 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic4 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact487 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic4 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact488 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic4 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact489 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic4 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact490 : CompactSpace (sp57) :=
  propLogic42 _ _ _ fact25 Shared03.fact844 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact491 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic4 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact492 : ¬(PrespectralSpace (sp57)) :=
  propLogic4 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact842 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic4 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic4 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact496 : ¬(Finite (sp57)) :=
  propLogic4 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact497 : Countable (sp57) :=
  propLogic42 _ _ _ fact15 Shared03.fact848 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact498 : ¬(FirstCountableTopology (sp57)) :=
  propLogic4 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact499 : ¬(SecondCountableTopology (sp57)) :=
  propLogic4 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact500 : ¬(BaireSpace (sp57)) :=
  propLogic4 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact501 : T0Space (sp57) :=
  propLogic42 _ _ _ fact43 Shared03.fact865 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact502 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic17 _ _ _ Shared00.fact158 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact503 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact196 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact504 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact162 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact505 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact161 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact506 : ¬(CompactSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact168 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact507 : ¬(PrespectralSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact176 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact192 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic17 _ _ _ Shared00.fact202 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact510 : ¬(Finite (sp20)) :=
  propLogic17 _ _ _ Shared00.fact185 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact511 : Countable (sp20) :=
  propLogic42 _ _ _ Shared02.fact399 Shared00.fact164 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact512 : TopologyByExample.TDSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact508 Shared02.fact406 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp67)))
private theorem fact513 : T1Space (sp62) :=
  propLogic14 _ _ _ Shared03.fact491 Shared02.fact400 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp67)))
private theorem fact514 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic5 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact515 : ¬(T2Space (sp62)) :=
  propLogic5 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp67)))
private theorem fact516 : TopologyByExample.DSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact492 Shared02.fact401 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact517 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact910 Shared02.fact409 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp67)))
private theorem fact518 : TopologyByExample.SoberSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact479 Shared02.fact405 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp67)))
private theorem fact519 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic3 _ _ Shared02.fact402 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp67)))
private theorem fact520 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic5 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp67)))
private theorem fact521 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic27 _ _ _ Shared02.fact406 fact519 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp67)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic5 _ _ _ fact521 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp67)))
private theorem fact523 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact399 Shared02.fact404 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp67)))
private theorem fact524 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic3 _ _ fact523 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp67)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic5 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic5 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp67)))
private theorem fact527 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact528 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ fact527 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact529 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic0 _ _ _ Shared02.fact405 fact528 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp67)))
private theorem fact530 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic5 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp67)))
private theorem fact531 : ¬(CompactSpace (sp62)) :=
  propLogic10 _ _ _ Shared03.fact501 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp67)))
private theorem fact532 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic5 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp67)))
private theorem fact533 : ¬(PrespectralSpace (sp67)) :=
  propLogic3 _ _ fact528 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp67)))
private theorem fact534 : ¬(PrespectralSpace (sp62)) :=
  propLogic5 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp67)))
private theorem fact535 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact902 Shared02.fact396 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp67)))
private theorem fact536 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact537 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic20 _ _ fact536 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact538 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic18 _ _ fact537 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact539 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic5 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp67)))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic5 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp67)))
private theorem fact541 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic25 _ _ _ Shared02.fact12 Shared02.fact5 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact542 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic20 _ _ fact541 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact543 : ¬(Finite (sp67)) :=
  propLogic39 _ _ fact542 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact544 : ¬(Finite (sp62)) :=
  propLogic5 _ _ _ fact543 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp67)))
private theorem fact545 : Countable (sp62) :=
  propLogic14 _ _ _ Shared03.fact31 Shared02.fact399 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp67)))
private theorem fact546 : ¬(FirstCountableTopology (sp62)) :=
  propLogic5 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp67)))
private theorem fact547 : ¬(SecondCountableTopology (sp62)) :=
  propLogic5 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp67)))
private theorem fact548 : ¬(BaireSpace (sp62)) :=
  propLogic10 _ _ _ Shared03.fact879 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp67)))
private theorem fact549 : T0Space (sp62) :=
  propLogic14 _ _ _ Shared03.fact512 Shared02.fact407 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp67)))
private theorem fact550 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact508 fact1 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact551 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact491 fact0 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact552 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact901 fact209 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact553 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact554 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact492 fact49 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact555 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact910 fact213 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact556 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact479 fact21 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact557 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact558 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact559 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact560 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact561 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact562 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic10 _ _ _ Shared03.fact501 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact563 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact564 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact565 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact902 fact224 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact566 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact567 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact568 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact36 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact569 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact31 fact15 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact570 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact571 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact572 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic5 _ _ _ fact41 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact573 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic14 _ _ _ Shared03.fact512 fact43 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact574 : TopologyByExample.TDSpace (sp59) :=
  propLogic42 _ _ _ fact1 Shared03.fact706 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact575 : ¬(T1Space (sp59)) :=
  propLogic17 _ _ _ Shared03.fact867 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact576 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact852 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact577 : ¬(T2Space (sp59)) :=
  propLogic17 _ _ _ Shared03.fact869 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact578 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact579 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact580 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact862 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact581 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic4 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact582 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic4 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact583 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic4 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic4 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic4 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : CompactSpace (sp59) :=
  propLogic42 _ _ _ fact25 Shared03.fact170 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic4 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : ¬(PrespectralSpace (sp59)) :=
  propLogic4 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact589 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic42 _ _ _ fact224 Shared02.fact959 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic4 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact591 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact873 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact592 : ¬(Finite (sp59)) :=
  propLogic17 _ _ _ Shared03.fact851 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact593 : Countable (sp59) :=
  propLogic42 _ _ _ fact15 Shared03.fact195 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact594 : ¬(FirstCountableTopology (sp59)) :=
  propLogic4 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact595 : ¬(SecondCountableTopology (sp59)) :=
  propLogic4 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact596 : ¬(BaireSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact839 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact597 : T0Space (sp59) :=
  propLogic42 _ _ _ fact43 Shared03.fact244 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact598 : TopologyByExample.TDSpace (sp68) :=
  propLogic14 _ _ _ fact1 Shared03.fact700 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact599 : TopologyByExample.TDSpace (sp46) :=
  propLogic16 _ _ fact598 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition600 : Nonempty (sp68) := by
  have h1269 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h1269
  have h1268 : Nonempty (sp68) := inferInstance
  exact h1268
private theorem fact601 : ¬(T1Space (sp46)) :=
  have _h1270 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1273 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact603 : ¬(T2Space (sp46)) :=
  have _h1276 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact604 : TopologyByExample.DSpace (sp68) :=
  propLogic14 _ _ _ fact49 Shared03.fact670 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact605 : TopologyByExample.DSpace (sp46) :=
  propLogic16 _ _ fact604 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact606 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact671 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic7 _ _ fact606 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact672 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact609 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic7 _ _ fact608 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact610 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic5 _ _ _ Shared03.fact666 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact611 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic7 _ _ fact610 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact701 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact613 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic7 _ _ fact612 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact674 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact615 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic7 _ _ fact614 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact616 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact673 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic7 _ _ fact616 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact618 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic10 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic7 _ _ fact618 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact620 : CompactSpace (sp46) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact621 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic10 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic7 _ _ fact621 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact623 : ¬(PrespectralSpace (sp68)) :=
  propLogic10 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : ¬(PrespectralSpace (sp46)) :=
  propLogic7 _ _ fact623 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact625 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic14 _ _ _ fact224 Shared02.fact431 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact626 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic16 _ _ fact625 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic10 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic7 _ _ fact627 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact629 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1329 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact630 : ¬(Finite (sp68)) :=
  propLogic5 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : ¬(Finite (sp46)) :=
  propLogic7 _ _ fact630 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact632 : Countable (sp68) :=
  propLogic14 _ _ _ fact15 Shared03.fact676 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact633 : Countable (sp46) :=
  propLogic16 _ _ fact632 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact634 : ¬(FirstCountableTopology (sp68)) :=
  propLogic10 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact635 : ¬(FirstCountableTopology (sp46)) :=
  propLogic7 _ _ fact634 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact636 : ¬(SecondCountableTopology (sp68)) :=
  propLogic10 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact637 : ¬(SecondCountableTopology (sp46)) :=
  propLogic7 _ _ fact636 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact638 : ¬(BaireSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact639 : ¬(BaireSpace (sp46)) :=
  propLogic7 _ _ fact638 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact640 : T0Space (sp68) :=
  propLogic14 _ _ _ fact43 Shared03.fact708 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact641 : T0Space (sp46) :=
  propLogic16 _ _ fact640 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact642 : T1Space (sp68) :=
  propLogic14 _ _ _ fact0 Shared03.fact669 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact643 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact644 : ¬(T2Space (sp68)) :=
  propLogic5 _ _ _ Shared03.fact749 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact645 : CompactSpace (sp68) :=
  propLogic14 _ _ _ fact25 Shared03.fact685 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact753 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact647 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic10 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact648 : ¬(T1Space (sp58)) :=
  propLogic10 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic10 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact650 : ¬(T2Space (sp58)) :=
  propLogic10 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact651 : TopologyByExample.DSpace (sp58) :=
  propLogic14 _ _ _ Shared03.fact384 fact49 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact652 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic14 _ _ _ Shared03.fact386 fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact653 : TopologyByExample.SoberSpace (sp58) :=
  propLogic14 _ _ _ Shared03.fact385 fact21 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact654 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic10 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact655 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic5 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic5 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact657 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic5 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact658 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic5 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact659 : CompactSpace (sp58) :=
  propLogic14 _ _ _ Shared03.fact165 fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact660 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic5 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact661 : ¬(PrespectralSpace (sp58)) :=
  propLogic5 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact662 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic14 _ _ _ Shared03.fact388 fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact663 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic5 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact664 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic10 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact665 : ¬(Finite (sp58)) :=
  propLogic10 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact666 : Countable (sp58) :=
  propLogic14 _ _ _ Shared03.fact192 fact15 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact667 : ¬(FirstCountableTopology (sp58)) :=
  propLogic5 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact668 : ¬(SecondCountableTopology (sp58)) :=
  propLogic5 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact669 : ¬(BaireSpace (sp58)) :=
  propLogic5 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact670 : T0Space (sp58) :=
  propLogic14 _ _ _ Shared03.fact240 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact671 : TopologyByExample.TDSpace (sp63) :=
  propLogic16 _ _ fact1 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact672 : ¬(T1Space (sp63)) :=
  have _h1416 : Nonempty (OnePoint ℚ) := condition96
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact673 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1419 : Nonempty (OnePoint ℚ) := condition96
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact674 : ¬(T2Space (sp63)) :=
  have _h1422 : Nonempty (OnePoint ℚ) := condition96
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact675 : TopologyByExample.DSpace (sp63) :=
  propLogic16 _ _ fact49 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact676 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic16 _ _ fact213 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact677 : TopologyByExample.SoberSpace (sp63) :=
  propLogic16 _ _ fact21 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic7 _ _ fact11 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic7 _ _ fact13 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic7 _ _ fact18 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact681 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic7 _ _ fact17 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact682 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic7 _ _ fact23 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact683 : CompactSpace (sp63) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact684 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic7 _ _ fact22 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact685 : ¬(PrespectralSpace (sp63)) :=
  propLogic7 _ _ fact28 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact686 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic16 _ _ fact224 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic7 _ _ fact31 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1451 : Nonempty (OnePoint ℚ) := condition96
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact689 : ¬(Finite (sp63)) :=
  propLogic7 _ _ fact36 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact690 : Countable (sp63) :=
  propLogic16 _ _ fact15 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact691 : ¬(FirstCountableTopology (sp63)) :=
  propLogic7 _ _ fact10 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact692 : ¬(SecondCountableTopology (sp63)) :=
  propLogic7 _ _ fact16 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact693 : ¬(BaireSpace (sp63)) :=
  propLogic7 _ _ fact41 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact694 : T0Space (sp63) :=
  propLogic16 _ _ fact43 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact695 : TopologyByExample.TDSpace (sp55) :=
  propLogic14 _ _ _ fact1 Shared02.fact406 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact696 : T1Space (sp55) :=
  propLogic14 _ _ _ fact0 Shared02.fact400 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic5 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact698 : ¬(T2Space (sp55)) :=
  propLogic5 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact699 : TopologyByExample.DSpace (sp55) :=
  propLogic14 _ _ _ fact49 Shared02.fact401 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact700 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic14 _ _ _ fact213 Shared02.fact409 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact701 : TopologyByExample.SoberSpace (sp55) :=
  propLogic14 _ _ _ fact21 Shared02.fact405 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact702 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic5 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic5 _ _ _ fact521 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic5 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic5 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact706 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic5 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact707 : CompactSpace (sp55) :=
  propLogic14 _ _ _ fact25 Shared02.fact397 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact708 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic5 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact709 : ¬(PrespectralSpace (sp55)) :=
  propLogic5 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact710 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic14 _ _ _ fact224 Shared02.fact396 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic5 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic5 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact713 : ¬(Finite (sp55)) :=
  propLogic5 _ _ _ fact543 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact714 : Countable (sp55) :=
  propLogic14 _ _ _ fact15 Shared02.fact399 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact715 : ¬(FirstCountableTopology (sp55)) :=
  propLogic5 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact716 : ¬(SecondCountableTopology (sp55)) :=
  propLogic5 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact717 : ¬(BaireSpace (sp55)) :=
  propLogic10 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact718 : T0Space (sp55) :=
  propLogic14 _ _ _ fact43 Shared02.fact407 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp67)))
private theorem fact719 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic10 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact720 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic5 _ _ _ fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact721 : ¬(T1Space (sp9)) :=
  propLogic10 _ _ _ Shared03.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact722 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact852 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact723 : ¬(T2Space (sp9)) :=
  propLogic10 _ _ _ Shared03.fact869 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact724 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact725 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact726 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact862 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact727 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic10 _ _ _ Shared03.fact633 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact728 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic5 _ _ _ fact727 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact729 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact1113 Shared03.fact414 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact730 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact1078 fact729 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact731 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic10 _ _ _ Shared03.fact637 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact732 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic5 _ _ _ fact731 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact733 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic10 _ _ _ Shared03.fact636 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic5 _ _ _ fact733 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact735 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact651 Shared03.fact408 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact736 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact187 fact735 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact737 : CompactSpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact648 Shared03.fact405 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact738 : CompactSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact170 fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact739 : LocallyCompactSpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact641 Shared03.fact407 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact740 : LocallyCompactSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact186 fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact741 : PrespectralSpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact640 Shared03.fact406 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact742 : PrespectralSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact688 fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact743 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact1201 Shared03.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact744 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic14 _ _ _ Shared02.fact959 fact743 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact745 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact639 Shared03.fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact746 : TopologicalSpace.NoetherianSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact169 fact745 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact873 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact748 : ¬(Finite (sp9)) :=
  propLogic10 _ _ _ Shared03.fact851 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact749 : ¬(Countable (sp26)) :=
  propLogic5 _ _ _ Shared03.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact750 : ¬(Countable (sp9)) :=
  propLogic5 _ _ _ fact749 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact751 : FirstCountableTopology (sp26) :=
  propLogic14 _ _ _ Shared03.fact655 Shared03.fact412 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact752 : FirstCountableTopology (sp9) :=
  propLogic14 _ _ _ Shared03.fact697 fact751 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact753 : ¬(SecondCountableTopology (sp26)) :=
  propLogic5 _ _ _ Shared03.fact416 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact754 : ¬(SecondCountableTopology (sp9)) :=
  propLogic5 _ _ _ fact753 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact755 : ¬(BaireSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact839 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact756 : T0Space (sp26) :=
  propLogic14 _ _ _ Shared03.fact631 Shared03.fact415 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact757 : T0Space (sp9) :=
  propLogic14 _ _ _ Shared03.fact244 fact756 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp26)))
private theorem fact758 : TopologyByExample.TDSpace (sp7) :=
  propLogic14 _ _ _ Shared02.fact406 Shared03.fact573 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(T1Space (sp7)) :=
  propLogic5 _ _ _ Shared03.fact577 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic10 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : ¬(T2Space (sp7)) :=
  propLogic10 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic5 _ _ _ Shared03.fact550 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic5 _ _ _ Shared03.fact580 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic5 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic10 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic10 _ _ _ fact521 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic10 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic10 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic10 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : CompactSpace (sp7) :=
  propLogic14 _ _ _ Shared02.fact397 Shared03.fact538 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic10 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(PrespectralSpace (sp7)) :=
  propLogic10 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic5 _ _ _ Shared03.fact535 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic10 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic10 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact776 : ¬(Finite (sp7)) :=
  propLogic10 _ _ _ fact543 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : ¬(Countable (sp7)) :=
  propLogic5 _ _ _ Shared03.fact548 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : ¬(FirstCountableTopology (sp7)) :=
  propLogic10 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : ¬(SecondCountableTopology (sp7)) :=
  propLogic10 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact780 : BaireSpace (sp7) :=
  propLogic14 _ _ _ Shared02.fact395 Shared03.fact532 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact781 : T0Space (sp7) :=
  propLogic14 _ _ _ Shared02.fact407 Shared03.fact575 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : TopologyByExample.TDSpace (sp31) :=
  propLogic13 _ _ _ Shared02.fact406 Shared03.fact744 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact783 : TopologyByExample.TDSpace (sp17) :=
  propLogic14 _ _ _ Shared03.fact456 fact782 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition784 : Nonempty (sp67) := by
  have h1645 : Nonempty (sp67) := inferInstance
  exact h1645
private theorem fact785 : ¬(T1Space (sp31)) :=
  have _h1646 : Nonempty (sp67) := condition784
  have _h1647 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared03.fact747 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact786 : ¬(T1Space (sp17)) :=
  propLogic5 _ _ _ fact785 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact787 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic10 _ _ _ Shared02.fact248 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact788 : ¬(T2Space (sp17)) :=
  propLogic10 _ _ _ Shared02.fact252 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact789 : TopologyByExample.DSpace (sp31) :=
  propLogic13 _ _ _ Shared02.fact401 Shared03.fact726 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact790 : TopologyByExample.DSpace (sp17) :=
  propLogic14 _ _ _ Shared03.fact427 fact789 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic10 _ _ _ Shared03.fact428 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic10 _ _ _ Shared03.fact429 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact793 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic10 _ _ _ Shared03.fact424 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact794 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic10 _ _ _ Shared03.fact457 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact795 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic10 _ _ _ Shared03.fact431 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic10 _ _ _ Shared03.fact430 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact797 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  have _h1672 : Nonempty (sp67) := condition784
  have _h1673 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact529 («conditional_rule.product-core-compact» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact798 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic5 _ _ _ fact797 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact799 : CompactSpace (sp31) :=
  propLogic13 _ _ _ Shared02.fact397 Shared03.fact718 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact800 : CompactSpace (sp17) :=
  propLogic14 _ _ _ Shared03.fact760 fact799 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact801 : ¬(LocallyCompactSpace (sp31)) :=
  have _h1682 : Nonempty (sp67) := condition784
  have _h1683 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic47 _ _ _ fact528 («conditional_rule.product-locally-compact-factors» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact802 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic5 _ _ _ fact801 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact803 : ¬(PrespectralSpace (sp31)) :=
  have _h1688 : Nonempty (sp67) := condition784
  have _h1689 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact533 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact804 : ¬(PrespectralSpace (sp17)) :=
  propLogic5 _ _ _ fact803 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact805 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  have _h1694 : Nonempty (sp67) := condition784
  have _h1695 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic9 _ _ _ _ _ Shared03.fact716 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact806 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic5 _ _ _ fact805 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact807 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  have _h1700 : Nonempty (sp67) := condition784
  have _h1701 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared03.fact737 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic5 _ _ _ fact807 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic10 _ _ _ Shared02.fact254 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact810 : ¬(Finite (sp17)) :=
  propLogic10 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact811 : ¬(Countable (sp17)) :=
  propLogic10 _ _ _ Shared03.fact446 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact812 : ¬(FirstCountableTopology (sp17)) :=
  propLogic10 _ _ _ Shared03.fact423 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact813 : ¬(SecondCountableTopology (sp17)) :=
  propLogic10 _ _ _ Shared03.fact449 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact814 : BaireSpace (sp31) :=
  have _h1716 : Nonempty (sp67) := condition784
  have _h1717 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic48 _ _ _ _ _ _ _ Shared02.fact395 Shared03.fact721 Shared02.fact393 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact815 : BaireSpace (sp17) :=
  propLogic14 _ _ _ Shared03.fact433 fact814 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact816 : T0Space (sp31) :=
  propLogic13 _ _ _ Shared02.fact407 Shared03.fact743 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact817 : T0Space (sp17) :=
  propLogic14 _ _ _ Shared03.fact462 fact816 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact818 : TopologyByExample.TDSpace (sp36) :=
  propLogic13 _ _ _ Shared02.fact406 Shared03.fact572 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact819 : TopologyByExample.TDSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact456 fact818 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact820 : T1Space (sp36) :=
  propLogic13 _ _ _ Shared02.fact400 Shared03.fact517 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact821 : T1Space (sp19) :=
  propLogic14 _ _ _ Shared03.fact426 fact820 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact822 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic10 _ _ _ Shared02.fact248 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact823 : ¬(T2Space (sp19)) :=
  propLogic10 _ _ _ Shared02.fact252 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact824 : TopologyByExample.DSpace (sp36) :=
  propLogic13 _ _ _ Shared02.fact401 Shared03.fact765 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact825 : TopologyByExample.DSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact427 fact824 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact826 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact428 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact827 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact429 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact828 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic10 _ _ _ Shared03.fact424 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact829 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact457 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact830 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact431 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact831 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact430 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact832 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  have _h1754 : Nonempty (sp67) := condition784
  have _h1755 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic4 _ _ _ fact529 («conditional_rule.product-core-compact» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact833 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic5 _ _ _ fact832 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact834 : CompactSpace (sp36) :=
  propLogic13 _ _ _ Shared02.fact397 Shared03.fact537 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact835 : CompactSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact760 fact834 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact836 : ¬(LocallyCompactSpace (sp36)) :=
  have _h1764 : Nonempty (sp67) := condition784
  have _h1765 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic47 _ _ _ fact528 («conditional_rule.product-locally-compact-factors» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact837 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic5 _ _ _ fact836 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact838 : ¬(PrespectralSpace (sp36)) :=
  have _h1770 : Nonempty (sp67) := condition784
  have _h1771 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic4 _ _ _ fact533 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact839 : ¬(PrespectralSpace (sp19)) :=
  propLogic5 _ _ _ fact838 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact840 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h1776 : Nonempty (sp67) := condition784
  have _h1777 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic9 _ _ _ _ _ Shared03.fact534 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact841 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic5 _ _ _ fact840 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact842 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h1782 : Nonempty (sp67) := condition784
  have _h1783 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact560 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact843 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic5 _ _ _ fact842 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact844 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic10 _ _ _ Shared02.fact254 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact845 : ¬(Finite (sp19)) :=
  propLogic10 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact846 : ¬(Countable (sp19)) :=
  propLogic10 _ _ _ Shared03.fact446 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact847 : ¬(FirstCountableTopology (sp19)) :=
  propLogic10 _ _ _ Shared03.fact423 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact848 : ¬(SecondCountableTopology (sp19)) :=
  propLogic10 _ _ _ Shared03.fact449 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact849 : BaireSpace (sp36) :=
  have _h1798 : Nonempty (sp67) := condition784
  have _h1799 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic48 _ _ _ _ _ _ _ Shared02.fact395 Shared03.fact529 Shared03.fact531 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact850 : BaireSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact433 fact849 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact851 : T0Space (sp36) :=
  propLogic13 _ _ _ Shared02.fact407 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact852 : T0Space (sp19) :=
  propLogic14 _ _ _ Shared03.fact462 fact851 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact853 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic1 _ _ _ Shared03.fact616 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact854 : ¬(T1Space (sp15)) :=
  propLogic1 _ _ _ Shared02.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1812 : Nonempty (sp67) := condition784
  have _h1813 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic78 _ _ _ Shared03.fact557 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic6 _ _ _ fact855 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact857 : ¬(T2Space (sp36)) :=
  have _h1818 : Nonempty (sp67) := condition784
  have _h1819 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact578 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact858 : ¬(T2Space (sp15)) :=
  propLogic6 _ _ _ fact857 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact859 : TopologyByExample.DSpace (sp15) :=
  propLogic15 _ _ _ Shared02.fact691 fact824 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact860 : TopologyByExample.SoberSpace (sp36) :=
  propLogic13 _ _ _ Shared02.fact405 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact861 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic11 _ _ fact860 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp36)))
private theorem fact862 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic15 _ _ _ Shared03.fact593 fact861 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact863 : TopologyByExample.SoberSpace (sp15) :=
  propLogic15 _ _ _ Shared03.fact592 fact860 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact864 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h1834 : Nonempty (sp67) := condition784
  have _h1835 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact520 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact865 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic6 _ _ _ fact864 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact866 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h1840 : Nonempty (sp67) := condition784
  have _h1841 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic52 _ _ _ _ _ Shared03.fact562 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact867 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic6 _ _ _ fact866 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact868 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h1846 : Nonempty (sp67) := condition784
  have _h1847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact525 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic6 _ _ _ fact868 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h1852 : Nonempty (sp67) := condition784
  have _h1853 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact524 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact871 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic6 _ _ _ fact870 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact872 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic6 _ _ _ fact832 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact873 : CompactSpace (sp15) :=
  propLogic15 _ _ _ Shared03.fact598 fact834 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact874 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic6 _ _ _ fact836 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact875 : ¬(PrespectralSpace (sp15)) :=
  propLogic6 _ _ _ fact838 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact876 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic6 _ _ _ fact840 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact877 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic6 _ _ _ fact842 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact878 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1870 : Nonempty (sp67) := condition784
  have _h1871 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact518 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact879 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic6 _ _ _ fact878 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact880 : ¬(Finite (sp36)) :=
  have _h1876 : Nonempty (sp67) := condition784
  have _h1877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact551 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact881 : ¬(Finite (sp15)) :=
  propLogic6 _ _ _ fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact882 : ¬(Countable (sp36)) :=
  have _h1882 : Nonempty (sp67) := condition784
  have _h1883 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic17 _ _ _ Shared03.fact547 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact883 : ¬(Countable (sp15)) :=
  propLogic6 _ _ _ fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact884 : ¬(FirstCountableTopology (sp36)) :=
  have _h1888 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic18 _ _ Shared02.fact402 («conditional_rule.product-first-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact885 : ¬(FirstCountableTopology (sp15)) :=
  propLogic6 _ _ _ fact884 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact886 : ¬(SecondCountableTopology (sp36)) :=
  have _h1893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic18 _ _ Shared02.fact404 («conditional_rule.product-second-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact887 : ¬(SecondCountableTopology (sp15)) :=
  propLogic6 _ _ _ fact886 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact888 : BaireSpace (sp15) :=
  propLogic15 _ _ _ Shared02.fact885 fact849 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact889 : T0Space (sp15) :=
  propLogic15 _ _ _ Shared03.fact618 fact851 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact890 : TopologyByExample.TDSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact498 Shared02.fact406 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact891 : T1Space (sp61) :=
  propLogic14 _ _ _ Shared01.fact501 Shared02.fact400 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact892 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic5 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact893 : ¬(T2Space (sp61)) :=
  propLogic5 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact894 : TopologyByExample.DSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact484 Shared02.fact401 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact895 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact502 Shared02.fact409 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact896 : TopologyByExample.SoberSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact497 Shared02.fact405 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact897 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic5 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact898 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic5 _ _ _ fact521 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact899 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic5 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact900 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic5 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact901 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic5 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact902 : ¬(CompactSpace (sp61)) :=
  propLogic10 _ _ _ Shared01.fact476 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact903 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic5 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact904 : ¬(PrespectralSpace (sp61)) :=
  propLogic5 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact905 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact475 Shared02.fact396 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact906 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic5 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact907 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic5 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact908 : ¬(Finite (sp61)) :=
  propLogic5 _ _ _ fact543 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact909 : ¬(Countable (sp61)) :=
  propLogic10 _ _ _ Shared01.fact482 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact910 : ¬(FirstCountableTopology (sp61)) :=
  propLogic5 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact911 : ¬(SecondCountableTopology (sp61)) :=
  propLogic5 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact912 : BaireSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact469 Shared02.fact395 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact913 : T0Space (sp61) :=
  propLogic14 _ _ _ Shared01.fact500 Shared02.fact407 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact914 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact915 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic12 _ _ fact914 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact916 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic11 _ _ fact915 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact917 : R0Space TopologyByExample.SequentialFan :=
  propLogic12 _ _ fact916 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact918 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact919 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic11 _ _ fact918 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact920 : T0Space TopologyByExample.SequentialFan :=
  propLogic11 _ _ fact919 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact921 : T1Space TopologyByExample.SequentialFan :=
  propLogic32 _ _ _ fact917 fact920 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact922 : T1Space (sp65) :=
  propLogic40 _ _ fact921 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact923 : TopologyByExample.TDSpace (sp65) :=
  propLogic12 _ _ fact922 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact924 : TopologyByExample.TDSpace (sp56) :=
  propLogic14 _ _ _ Shared01.fact498 fact923 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact925 : T1Space (sp56) :=
  propLogic14 _ _ _ Shared01.fact501 fact922 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact926 : TopologyByExample.KCSpace (sp65) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact927 : TopologyByExample.KCSpace (sp56) :=
  propLogic14 _ _ _ Shared01.fact474 fact926 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact928 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact929 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic11 _ _ fact928 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact930 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic24 _ _ _ fact916 fact929 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact931 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact932 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic30 _ _ _ fact930 fact931 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact933 : ¬(T2Space (sp65)) :=
  propLogic89 _ _ _ fact932 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact934 : ¬(T2Space (sp56)) :=
  propLogic5 _ _ _ fact933 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact935 : TopologyByExample.DSpace (sp65) :=
  propLogic12 _ _ fact922 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact936 : TopologyByExample.DSpace (sp56) :=
  propLogic14 _ _ _ Shared01.fact484 fact935 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact937 : T25Space TopologyByExample.SequentialFan :=
  propLogic50 _ _ _ fact920 fact916 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact938 : T2Space TopologyByExample.SequentialFan :=
  propLogic12 _ _ fact937 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact939 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ fact938 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact940 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic14 _ _ _ Shared01.fact502 fact939 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact941 : TopologyByExample.SoberSpace (sp65) :=
  propLogic88 _ _ _ _ _ _ _ _ _ _ fact938 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact942 : TopologyByExample.SoberSpace (sp56) :=
  propLogic14 _ _ _ Shared01.fact497 fact941 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact943 : ¬(FirstCountableTopology (sp65)) :=
  propLogic18 _ _ fact931 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact944 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp65)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic5 _ _ _ fact944 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact946 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic27 _ _ _ fact923 fact944 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact947 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic5 _ _ _ fact946 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact948 : Countable (sp65) :=
  propLogic40 _ _ fact928 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact949 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic20 _ _ fact931 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact950 : ¬(SecondCountableTopology (sp65)) :=
  propLogic18 _ _ fact949 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic35 _ _ _ fact948 fact950 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp65)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic3 _ _ fact951 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic5 _ _ _ fact952 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact954 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic5 _ _ _ fact951 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact955 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic3 _ _ fact932 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact956 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ fact955 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact957 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic0 _ _ _ fact941 fact956 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp65)))
private theorem fact958 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic5 _ _ _ fact957 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact959 : ¬(CompactSpace (sp56)) :=
  propLogic10 _ _ _ Shared01.fact476 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact960 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic5 _ _ _ fact956 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact961 : ¬(PrespectralSpace (sp65)) :=
  propLogic3 _ _ fact956 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact962 : ¬(PrespectralSpace (sp56)) :=
  propLogic5 _ _ _ fact961 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact963 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic86 _ _ _ _ _ _ _ _ _ _ fact938 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact964 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic14 _ _ _ Shared01.fact475 fact963 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact965 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic12 _ _ fact919 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact966 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic3 _ _ fact949 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic122 _ _ _ _ _ fact928 fact921 fact965 fact966 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact968 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic18 _ _ fact967 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact969 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic5 _ _ _ fact968 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact970 : ¬(CompletelyRegularSpace (sp65)) :=
  propLogic87 _ _ _ _ fact921 fact932 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact971 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic20 _ _ fact970 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp65)))
private theorem fact972 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic5 _ _ _ fact971 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact973 : ¬(Finite (sp65)) :=
  propLogic39 _ _ fact966 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact974 : ¬(Finite (sp56)) :=
  propLogic5 _ _ _ fact973 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact975 : ¬(Countable (sp56)) :=
  propLogic10 _ _ _ Shared01.fact482 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact976 : ¬(FirstCountableTopology (sp56)) :=
  propLogic5 _ _ _ fact943 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact977 : ¬(SecondCountableTopology (sp56)) :=
  propLogic5 _ _ _ fact950 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact978 : BaireSpace (sp65) :=
  propLogic81 _ _ fact965 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact979 : BaireSpace (sp56) :=
  propLogic14 _ _ _ Shared01.fact469 fact978 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact980 : T0Space (sp65) :=
  propLogic40 _ _ fact920 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact981 : T0Space (sp56) :=
  propLogic14 _ _ _ Shared01.fact500 fact980 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact982 : TopologyByExample.TDSpace (sp24) :=
  propLogic42 _ _ _ Shared02.fact406 Shared03.fact571 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact983 : ¬(T1Space (sp24)) :=
  propLogic17 _ _ _ Shared03.fact576 («conditional_rule.sum-t1» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact610 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact985 : ¬(T2Space (sp24)) :=
  propLogic17 _ _ _ Shared03.fact621 («conditional_rule.sum-t2» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact986 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact549 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact987 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact568 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact988 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact989 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic4 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact990 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact606 («conditional_rule.sum-scott» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact991 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic4 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact992 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic4 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact993 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic4 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact994 : CompactSpace (sp24) :=
  propLogic42 _ _ _ Shared02.fact397 Shared03.fact536 («conditional_rule.sum-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact995 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic4 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact996 : ¬(PrespectralSpace (sp24)) :=
  propLogic4 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact997 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic42 _ _ _ Shared02.fact396 Shared00.fact130 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact998 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic4 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact999 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact629 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1000 : ¬(Finite (sp24)) :=
  propLogic17 _ _ _ Shared03.fact607 («conditional_rule.sum-finite» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1001 : ¬(Countable (sp24)) :=
  propLogic17 _ _ _ Shared03.fact603 («conditional_rule.sum-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1002 : ¬(FirstCountableTopology (sp24)) :=
  propLogic4 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1003 : ¬(SecondCountableTopology (sp24)) :=
  propLogic17 _ _ _ Shared03.fact565 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1004 : BaireSpace (sp24) :=
  propLogic42 _ _ _ Shared02.fact395 Shared03.fact527 («conditional_rule.sum-baire» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1005 : T0Space (sp24) :=
  propLogic42 _ _ _ Shared02.fact407 Shared03.fact567 («conditional_rule.sum-t0» (X := (sp67)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1006 : TopologyByExample.TDSpace (sp49) :=
  propLogic42 _ _ _ Shared03.fact456 Shared02.fact406 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1007 : T1Space (sp49) :=
  propLogic42 _ _ _ Shared03.fact426 Shared02.fact400 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic4 _ _ _ Shared02.fact248 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1009 : ¬(T2Space (sp49)) :=
  propLogic4 _ _ _ Shared02.fact252 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1010 : TopologyByExample.DSpace (sp49) :=
  propLogic42 _ _ _ Shared03.fact427 Shared02.fact401 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1011 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic4 _ _ _ Shared03.fact428 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1012 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic4 _ _ _ Shared03.fact429 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic4 _ _ _ Shared03.fact424 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1014 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic4 _ _ _ Shared03.fact457 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic4 _ _ _ Shared03.fact431 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic4 _ _ _ Shared03.fact430 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1017 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic17 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1018 : CompactSpace (sp49) :=
  propLogic42 _ _ _ Shared03.fact760 Shared02.fact397 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1019 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic17 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1020 : ¬(PrespectralSpace (sp49)) :=
  propLogic17 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1021 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic42 _ _ _ Shared03.fact437 Shared02.fact396 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic17 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1023 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic4 _ _ _ Shared02.fact254 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1024 : ¬(Finite (sp49)) :=
  propLogic4 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1025 : ¬(Countable (sp49)) :=
  propLogic4 _ _ _ Shared03.fact446 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1026 : ¬(FirstCountableTopology (sp49)) :=
  propLogic4 _ _ _ Shared03.fact423 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1027 : ¬(SecondCountableTopology (sp49)) :=
  propLogic4 _ _ _ Shared03.fact449 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1028 : BaireSpace (sp49) :=
  propLogic42 _ _ _ Shared03.fact433 Shared02.fact395 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1029 : T0Space (sp49) :=
  propLogic42 _ _ _ Shared03.fact462 Shared02.fact407 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp67)))
private theorem fact1030 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic10 _ _ _ Shared03.fact616 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1031 : ¬(T1Space (sp44)) :=
  propLogic10 _ _ _ Shared02.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic5 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1033 : ¬(T2Space (sp44)) :=
  propLogic5 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1034 : TopologyByExample.DSpace (sp44) :=
  propLogic14 _ _ _ Shared02.fact691 Shared02.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1035 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic14 _ _ _ Shared03.fact593 Shared02.fact409 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1036 : TopologyByExample.SoberSpace (sp44) :=
  propLogic14 _ _ _ Shared03.fact592 Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic5 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1038 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic5 _ _ _ fact521 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic5 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic5 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1041 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic5 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1042 : CompactSpace (sp44) :=
  propLogic14 _ _ _ Shared03.fact598 Shared02.fact397 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1043 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic5 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1044 : ¬(PrespectralSpace (sp44)) :=
  propLogic5 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1045 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic14 _ _ _ Shared02.fact886 Shared02.fact396 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1046 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic5 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic5 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1048 : ¬(Finite (sp44)) :=
  propLogic5 _ _ _ fact543 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1049 : ¬(Countable (sp44)) :=
  propLogic10 _ _ _ Shared02.fact832 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1050 : ¬(FirstCountableTopology (sp44)) :=
  propLogic5 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1051 : ¬(SecondCountableTopology (sp44)) :=
  propLogic5 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1052 : BaireSpace (sp44) :=
  propLogic14 _ _ _ Shared02.fact885 Shared02.fact395 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1053 : T0Space (sp44) :=
  propLogic14 _ _ _ Shared03.fact618 Shared02.fact407 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp67)))
private theorem fact1054 : TopologyByExample.TDSpace (sp51) :=
  propLogic42 _ _ _ Shared00.fact1157 Shared02.fact406 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1055 : T1Space (sp51) :=
  propLogic42 _ _ _ Shared00.fact1161 Shared02.fact400 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1056 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1057 : ¬(T2Space (sp51)) :=
  propLogic17 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1058 : TopologyByExample.DSpace (sp51) :=
  propLogic42 _ _ _ Shared00.fact1153 Shared02.fact401 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1059 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic42 _ _ _ Shared00.fact1162 Shared02.fact409 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1060 : TopologyByExample.SoberSpace (sp51) :=
  propLogic42 _ _ _ Shared00.fact1155 Shared02.fact405 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1061 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic17 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1062 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic17 _ _ _ fact521 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1063 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic17 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1064 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic17 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1065 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic17 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1066 : CompactSpace (sp51) :=
  propLogic42 _ _ _ Shared00.fact1145 Shared02.fact397 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1067 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic17 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1068 : ¬(PrespectralSpace (sp51)) :=
  propLogic17 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1069 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic42 _ _ _ Shared00.fact1144 Shared02.fact396 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1070 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic17 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1071 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1072 : ¬(Finite (sp51)) :=
  propLogic17 _ _ _ fact543 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1073 : ¬(Countable (sp51)) :=
  propLogic4 _ _ _ Shared00.fact1150 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1074 : ¬(FirstCountableTopology (sp51)) :=
  propLogic17 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1075 : ¬(SecondCountableTopology (sp51)) :=
  propLogic17 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1076 : BaireSpace (sp51) :=
  propLogic42 _ _ _ Shared00.fact1141 Shared02.fact395 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1077 : T0Space (sp51) :=
  propLogic42 _ _ _ Shared00.fact1160 Shared02.fact407 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1078 : TopologyByExample.TDSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1157 fact923 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1079 : T1Space (sp48) :=
  propLogic42 _ _ _ Shared00.fact1161 fact922 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1080 : TopologyByExample.KCSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1143 fact926 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1081 : ¬(T2Space (sp48)) :=
  propLogic17 _ _ _ fact933 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1082 : TopologyByExample.DSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1153 fact935 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1083 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1162 fact939 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1084 : TopologyByExample.SoberSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1155 fact941 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1085 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic17 _ _ _ fact944 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1086 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic17 _ _ _ fact946 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1087 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic17 _ _ _ fact952 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1088 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic17 _ _ _ fact951 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1089 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic17 _ _ _ fact957 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1090 : CompactSpace (sp65) :=
  propLogic8 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1091 : CompactSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1145 fact1090 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1092 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic17 _ _ _ fact956 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1093 : ¬(PrespectralSpace (sp48)) :=
  propLogic17 _ _ _ fact961 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1094 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1144 fact963 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1095 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic17 _ _ _ fact968 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1096 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic17 _ _ _ fact971 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1097 : ¬(Finite (sp48)) :=
  propLogic17 _ _ _ fact973 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1098 : ¬(Countable (sp48)) :=
  propLogic4 _ _ _ Shared00.fact1150 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1099 : ¬(FirstCountableTopology (sp48)) :=
  propLogic17 _ _ _ fact943 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1100 : ¬(SecondCountableTopology (sp48)) :=
  propLogic17 _ _ _ fact950 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1101 : BaireSpace (sp48) :=
  propLogic42 _ _ _ Shared00.fact1141 fact978 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1102 : T0Space (sp48) :=
  propLogic42 _ _ _ Shared00.fact1160 fact980 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1103 : TopologyByExample.TDSpace (sp8) :=
  propLogic14 _ _ _ Shared02.fact406 Shared00.fact678 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1104 : ¬(T1Space (sp8)) :=
  propLogic5 _ _ _ Shared00.fact681 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1105 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic10 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1106 : ¬(T2Space (sp8)) :=
  propLogic10 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic5 _ _ _ Shared00.fact662 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1108 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic5 _ _ _ Shared00.fact684 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1109 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic5 _ _ _ Shared00.fact675 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1110 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic10 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic10 _ _ _ fact521 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1112 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic10 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic10 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1114 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic10 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : CompactSpace (sp8) :=
  propLogic14 _ _ _ Shared02.fact397 Shared03.fact1144 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1116 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic10 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1117 : ¬(PrespectralSpace (sp8)) :=
  propLogic10 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1118 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic5 _ _ _ Shared03.fact1141 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1119 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic10 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1120 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic10 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1121 : ¬(Finite (sp8)) :=
  propLogic10 _ _ _ fact543 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : Countable (sp8) :=
  propLogic14 _ _ _ Shared02.fact399 Shared00.fact660 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1123 : ¬(FirstCountableTopology (sp8)) :=
  propLogic10 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : ¬(SecondCountableTopology (sp8)) :=
  propLogic10 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1125 : BaireSpace (sp8) :=
  propLogic14 _ _ _ Shared02.fact395 Shared00.fact644 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1126 : T0Space (sp8) :=
  propLogic14 _ _ _ Shared02.fact407 Shared03.fact1168 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1127 : TopologyByExample.TDSpace (sp14) :=
  propLogic16 _ _ fact381 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1128 : Nonempty (sp34) := by
  have h2368 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h2368
  have h2367 : Nonempty (sp34) := inferInstance
  exact h2367
private theorem fact1129 : ¬(T1Space (sp14)) :=
  have _h2369 : Nonempty (sp34) := condition1128
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1130 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2372 : Nonempty (sp34) := condition1128
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1131 : ¬(T2Space (sp14)) :=
  have _h2375 : Nonempty (sp34) := condition1128
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1132 : TopologyByExample.DSpace (sp14) :=
  propLogic16 _ _ fact385 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1133 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic7 _ _ fact386 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1134 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic7 _ _ fact387 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1135 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic2 _ _ fact388 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1136 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic22 _ _ _ fact389 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1137 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic7 _ _ fact390 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1138 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic7 _ _ fact391 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1139 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic7 _ _ fact392 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1140 : CompactSpace (sp14) :=
  propLogic16 _ _ fact393 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1141 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic7 _ _ fact394 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1142 : ¬(PrespectralSpace (sp14)) :=
  propLogic7 _ _ fact395 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1143 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic7 _ _ fact396 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1144 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic7 _ _ fact397 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1145 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2404 : Nonempty (sp34) := condition1128
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1146 : ¬(Finite (sp14)) :=
  propLogic7 _ _ fact399 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1147 : Countable (sp14) :=
  propLogic16 _ _ fact400 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1148 : ¬(FirstCountableTopology (sp14)) :=
  propLogic7 _ _ fact401 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1149 : ¬(SecondCountableTopology (sp14)) :=
  propLogic7 _ _ fact402 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1150 : BaireSpace (sp14) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1151 : T0Space (sp14) :=
  propLogic16 _ _ fact404 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1152 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic1 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1153 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1154 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic1 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1155 : ¬(T2Space (sp12)) :=
  propLogic1 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1156 : TopologyByExample.DSpace (sp12) :=
  propLogic15 _ _ _ Shared03.fact384 fact789 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1157 : TopologyByExample.SoberSpace (sp31) :=
  propLogic13 _ _ _ Shared02.fact405 Shared02.fact387 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1158 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic11 _ _ fact1157 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp31)))
private theorem fact1159 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic15 _ _ _ Shared03.fact386 fact1158 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1160 : TopologyByExample.SoberSpace (sp12) :=
  propLogic15 _ _ _ Shared03.fact385 fact1157 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1161 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic1 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1162 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  have _h2440 : Nonempty (sp67) := condition784
  have _h2441 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic21 _ _ _ _ _ fact521 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1163 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic6 _ _ _ fact1162 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1164 : ¬(TopologyByExample.BSpace (sp31)) :=
  have _h2446 : Nonempty (sp67) := condition784
  have _h2447 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact524 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic6 _ _ _ fact1164 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1166 : ¬(TopologyByExample.CSpace (sp31)) :=
  have _h2452 : Nonempty (sp67) := condition784
  have _h2453 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact523 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1167 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic6 _ _ _ fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1168 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic6 _ _ _ fact797 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1169 : CompactSpace (sp12) :=
  propLogic15 _ _ _ Shared03.fact165 fact799 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1170 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic6 _ _ _ fact801 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1171 : ¬(PrespectralSpace (sp12)) :=
  propLogic6 _ _ _ fact803 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1172 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic6 _ _ _ fact805 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic6 _ _ _ fact807 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1174 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic1 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1175 : ¬(Finite (sp12)) :=
  propLogic1 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1176 : Countable (sp31) :=
  propLogic13 _ _ _ Shared02.fact399 Shared03.fact724 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1177 : Countable (sp12) :=
  propLogic15 _ _ _ Shared03.fact192 fact1176 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1178 : ¬(FirstCountableTopology (sp31)) :=
  have _h2478 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic18 _ _ Shared02.fact402 («conditional_rule.product-first-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1179 : ¬(FirstCountableTopology (sp12)) :=
  propLogic6 _ _ _ fact1178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1180 : ¬(SecondCountableTopology (sp31)) :=
  have _h2483 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic18 _ _ Shared02.fact404 («conditional_rule.product-second-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1181 : ¬(SecondCountableTopology (sp12)) :=
  propLogic6 _ _ _ fact1180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1182 : BaireSpace (sp12) :=
  propLogic15 _ _ _ Shared03.fact387 fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1183 : T0Space (sp12) :=
  propLogic15 _ _ _ Shared03.fact240 fact816 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2491 : Nonempty (sp67) := condition784
  have _h2492 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic78 _ _ _ Shared02.fact384 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1185 : ¬(T2Space (sp31)) :=
  have _h2495 : Nonempty (sp67) := condition784
  have _h2496 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared02.fact391 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1186 : ¬(AlexandrovDiscrete (sp31)) :=
  have _h2499 : Nonempty (sp67) := condition784
  have _h2500 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic4 _ _ _ fact519 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2503 : Nonempty (sp67) := condition784
  have _h2504 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared02.fact394 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1188 : ¬(Finite (sp31)) :=
  have _h2507 : Nonempty (sp67) := condition784
  have _h2508 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition440
  propLogic17 _ _ _ Shared02.fact382 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1189 : TopologyByExample.TDSpace (sp41) :=
  propLogic42 _ _ _ Shared02.fact406 Shared03.fact855 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1190 : T1Space (sp41) :=
  propLogic42 _ _ _ Shared02.fact400 Shared03.fact854 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1191 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic4 _ _ _ Shared02.fact403 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1192 : ¬(T2Space (sp41)) :=
  propLogic4 _ _ _ Shared02.fact408 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1193 : TopologyByExample.DSpace (sp41) :=
  propLogic42 _ _ _ Shared02.fact401 Shared03.fact883 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1194 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic42 _ _ _ Shared02.fact409 Shared03.fact1260 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1195 : TopologyByExample.SoberSpace (sp41) :=
  propLogic42 _ _ _ Shared02.fact405 Shared03.fact887 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1196 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic4 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1197 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic4 _ _ _ fact521 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic4 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1199 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic4 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1200 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic4 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1201 : CompactSpace (sp41) :=
  propLogic42 _ _ _ Shared02.fact397 Shared03.fact844 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1202 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic4 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1203 : ¬(PrespectralSpace (sp41)) :=
  propLogic4 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1204 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic17 _ _ _ Shared03.fact842 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1205 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic4 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1206 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic4 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1207 : ¬(Finite (sp41)) :=
  propLogic4 _ _ _ fact543 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1208 : Countable (sp41) :=
  propLogic42 _ _ _ Shared02.fact399 Shared03.fact848 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1209 : ¬(FirstCountableTopology (sp41)) :=
  propLogic4 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1210 : ¬(SecondCountableTopology (sp41)) :=
  propLogic4 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1211 : BaireSpace (sp41) :=
  propLogic42 _ _ _ Shared02.fact395 Shared03.fact1254 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1212 : T0Space (sp41) :=
  propLogic42 _ _ _ Shared02.fact407 Shared03.fact865 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1213 : TopologyByExample.TDSpace (sp43) :=
  propLogic14 _ _ _ Shared02.fact368 fact923 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1214 : T1Space (sp43) :=
  propLogic14 _ _ _ Shared02.fact364 fact922 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1215 : TopologyByExample.KCSpace (sp43) :=
  propLogic14 _ _ _ Shared02.fact356 fact926 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1216 : ¬(T2Space (sp43)) :=
  propLogic5 _ _ _ fact933 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1217 : TopologyByExample.DSpace (sp43) :=
  propLogic14 _ _ _ Shared02.fact365 fact935 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1218 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic14 _ _ _ Shared02.fact371 fact939 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1219 : TopologyByExample.SoberSpace (sp43) :=
  propLogic14 _ _ _ Shared02.fact361 fact941 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1220 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic10 _ _ _ Shared02.fact348 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1221 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact369 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1222 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact351 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1223 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1224 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact362 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1225 : ¬(CompactSpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact359 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1226 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact347 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1227 : ¬(PrespectralSpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact360 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1228 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic14 _ _ _ Shared02.fact357 fact963 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1229 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic10 _ _ _ Shared02.fact367 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1230 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic5 _ _ _ fact971 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1231 : ¬(Finite (sp43)) :=
  propLogic10 _ _ _ Shared02.fact366 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1232 : Countable (sp43) :=
  propLogic14 _ _ _ Shared02.fact363 fact948 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1233 : ¬(FirstCountableTopology (sp43)) :=
  propLogic5 _ _ _ fact943 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1234 : ¬(SecondCountableTopology (sp43)) :=
  propLogic5 _ _ _ fact950 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1235 : BaireSpace (sp43) :=
  propLogic14 _ _ _ Shared02.fact353 fact978 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1236 : T0Space (sp43) :=
  propLogic14 _ _ _ Shared02.fact370 fact980 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1237 : TopologyByExample.TDSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact406 Shared01.fact376 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : ¬(T1Space (sp40)) :=
  propLogic17 _ _ _ Shared03.fact961 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact949 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : ¬(T2Space (sp40)) :=
  propLogic17 _ _ _ Shared03.fact963 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact944 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact957 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact958 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic4 _ _ _ fact519 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic4 _ _ _ fact521 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic4 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic4 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic4 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : CompactSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact397 Shared03.fact1225 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic4 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : ¬(PrespectralSpace (sp40)) :=
  propLogic4 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact396 Shared03.fact1202 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic4 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact967 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(Finite (sp40)) :=
  propLogic17 _ _ _ Shared03.fact948 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : Countable (sp40) :=
  propLogic42 _ _ _ Shared02.fact399 Shared03.fact1212 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : ¬(FirstCountableTopology (sp40)) :=
  propLogic4 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(SecondCountableTopology (sp40)) :=
  propLogic4 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : BaireSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact395 Shared03.fact936 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : T0Space (sp40) :=
  propLogic42 _ _ _ Shared02.fact407 Shared03.fact956 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : TopologyByExample.TDSpace (sp45) :=
  propLogic16 _ _ fact598 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1262 : ¬(T1Space (sp45)) :=
  have _h2657 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1263 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2660 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1264 : ¬(T2Space (sp45)) :=
  have _h2663 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1265 : TopologyByExample.DSpace (sp45) :=
  propLogic16 _ _ fact604 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1266 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic7 _ _ fact606 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1267 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic7 _ _ fact608 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1268 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic2 _ _ fact610 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1269 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic22 _ _ _ fact612 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1270 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic7 _ _ fact614 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1271 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic7 _ _ fact616 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1272 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic7 _ _ fact618 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1273 : CompactSpace (sp45) :=
  propLogic16 _ _ fact645 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1274 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic7 _ _ fact621 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1275 : ¬(PrespectralSpace (sp45)) :=
  propLogic7 _ _ fact623 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1276 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic16 _ _ fact625 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1277 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic7 _ _ fact627 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1278 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2692 : Nonempty (sp68) := condition600
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1279 : ¬(Finite (sp45)) :=
  propLogic7 _ _ fact630 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1280 : Countable (sp45) :=
  propLogic16 _ _ fact632 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1281 : ¬(FirstCountableTopology (sp45)) :=
  propLogic7 _ _ fact634 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1282 : ¬(SecondCountableTopology (sp45)) :=
  propLogic7 _ _ fact636 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1283 : BaireSpace (sp45) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1284 : T0Space (sp45) :=
  propLogic16 _ _ fact640 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1285 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic10 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1286 : ¬(T1Space (sp42)) :=
  propLogic10 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic10 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1288 : ¬(T2Space (sp42)) :=
  propLogic10 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1289 : TopologyByExample.DSpace (sp42) :=
  propLogic14 _ _ _ Shared03.fact384 Shared02.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1290 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic14 _ _ _ Shared03.fact386 Shared02.fact409 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1291 : TopologyByExample.SoberSpace (sp42) :=
  propLogic14 _ _ _ Shared03.fact385 Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic10 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic5 _ _ _ fact521 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic5 _ _ _ fact524 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic5 _ _ _ fact523 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic5 _ _ _ fact529 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1297 : CompactSpace (sp42) :=
  propLogic14 _ _ _ Shared03.fact165 Shared02.fact397 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic5 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1299 : ¬(PrespectralSpace (sp42)) :=
  propLogic5 _ _ _ fact533 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1300 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic14 _ _ _ Shared03.fact388 Shared02.fact396 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic5 _ _ _ fact538 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic10 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1303 : ¬(Finite (sp42)) :=
  propLogic10 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1304 : Countable (sp42) :=
  propLogic14 _ _ _ Shared03.fact192 Shared02.fact399 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1305 : ¬(FirstCountableTopology (sp42)) :=
  propLogic5 _ _ _ Shared02.fact402 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1306 : ¬(SecondCountableTopology (sp42)) :=
  propLogic5 _ _ _ Shared02.fact404 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1307 : BaireSpace (sp42) :=
  propLogic14 _ _ _ Shared03.fact387 Shared02.fact395 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1308 : T0Space (sp42) :=
  propLogic14 _ _ _ Shared03.fact240 Shared02.fact407 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact1309 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic5 _ _ _ Shared02.fact1178 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1310 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic6 _ _ _ fact1309 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1311 : ¬(T1Space (sp10)) :=
  propLogic10 _ _ _ Shared03.fact419 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1312 : ¬(T1Space (sp4)) :=
  propLogic6 _ _ _ fact1311 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1313 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic6 _ _ _ fact1313 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1315 : ¬(T2Space (sp10)) :=
  propLogic10 _ _ _ Shared03.fact420 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1316 : ¬(T2Space (sp4)) :=
  propLogic6 _ _ _ fact1315 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1317 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact410 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic6 _ _ _ fact1317 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1320 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic6 _ _ _ fact1319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact418 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1322 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic6 _ _ _ fact1321 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic5 _ _ _ Shared02.fact1145 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic6 _ _ _ fact1323 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1325 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact414 Shared02.fact1127 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1326 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic15 _ _ _ Shared03.fact1113 fact1325 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic5 _ _ _ Shared02.fact1149 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1328 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic6 _ _ _ fact1327 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1329 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic1 _ _ _ Shared03.fact636 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1330 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact408 Shared02.fact1165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1331 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic15 _ _ _ Shared03.fact651 fact1330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1332 : CompactSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact405 Shared02.fact1157 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1333 : CompactSpace (sp4) :=
  propLogic15 _ _ _ Shared03.fact648 fact1332 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1334 : LocallyCompactSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact407 Shared02.fact1170 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1335 : LocallyCompactSpace (sp4) :=
  propLogic15 _ _ _ Shared03.fact641 fact1334 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1336 : ¬(PrespectralSpace (sp10)) :=
  propLogic5 _ _ _ Shared02.fact1159 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1337 : ¬(PrespectralSpace (sp4)) :=
  propLogic6 _ _ _ fact1336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1338 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic5 _ _ _ Shared02.fact1112 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1339 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic6 _ _ _ fact1338 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic5 _ _ _ Shared00.fact909 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic6 _ _ _ fact1340 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1343 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic6 _ _ _ fact1342 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1344 : ¬(Finite (sp10)) :=
  propLogic10 _ _ _ Shared03.fact411 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1345 : ¬(Finite (sp4)) :=
  propLogic6 _ _ _ fact1344 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1346 : ¬(Countable (sp10)) :=
  propLogic10 _ _ _ Shared03.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1347 : ¬(Countable (sp4)) :=
  propLogic6 _ _ _ fact1346 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1348 : FirstCountableTopology (sp10) :=
  propLogic14 _ _ _ Shared03.fact412 Shared02.fact1120 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1349 : FirstCountableTopology (sp4) :=
  propLogic15 _ _ _ Shared03.fact655 fact1348 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1350 : ¬(SecondCountableTopology (sp10)) :=
  propLogic10 _ _ _ Shared03.fact416 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1351 : ¬(SecondCountableTopology (sp4)) :=
  propLogic6 _ _ _ fact1350 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1352 : BaireSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact401 Shared02.fact1109 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1353 : BaireSpace (sp4) :=
  propLogic15 _ _ _ Shared03.fact1102 fact1352 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1354 : T0Space (sp10) :=
  propLogic14 _ _ _ Shared03.fact415 Shared02.fact1138 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1355 : T0Space (sp4) :=
  propLogic15 _ _ _ Shared03.fact631 fact1354 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1356 : TopologyByExample.CSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact402 Shared02.fact1125 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1357 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic5 _ _ _ fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1358 : ¬(T1Space (sp11)) :=
  propLogic10 _ _ _ Shared01.fact810 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic10 _ _ _ Shared01.fact832 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1360 : ¬(T2Space (sp11)) :=
  propLogic10 _ _ _ Shared01.fact841 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1361 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic5 _ _ _ Shared03.fact410 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1362 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic5 _ _ _ fact1361 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1363 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic5 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1364 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic5 _ _ _ fact1363 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic5 _ _ _ Shared03.fact418 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1366 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic5 _ _ _ fact1365 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1367 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic5 _ _ _ fact727 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1368 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact1196 fact729 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1369 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic5 _ _ _ fact731 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1370 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic5 _ _ _ fact733 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1371 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact176 fact735 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1372 : CompactSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact163 fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1373 : LocallyCompactSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact175 fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1374 : PrespectralSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact822 fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1375 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic10 _ _ _ Shared03.fact157 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1376 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic10 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1377 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic10 _ _ _ Shared01.fact846 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1378 : ¬(Finite (sp11)) :=
  propLogic10 _ _ _ Shared00.fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1379 : ¬(Countable (sp11)) :=
  propLogic5 _ _ _ fact749 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1380 : FirstCountableTopology (sp11) :=
  propLogic14 _ _ _ Shared03.fact827 fact751 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1381 : ¬(SecondCountableTopology (sp11)) :=
  propLogic5 _ _ _ fact753 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1382 : BaireSpace (sp26) :=
  propLogic14 _ _ _ Shared03.fact1102 Shared03.fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1383 : BaireSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact818 fact1382 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1384 : T0Space (sp11) :=
  propLogic14 _ _ _ Shared03.fact239 fact756 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1385 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic6 _ _ _ fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1386 : ¬(T1Space (sp26)) :=
  propLogic5 _ _ _ Shared03.fact419 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1387 : ¬(T1Space (sp6)) :=
  propLogic6 _ _ _ fact1386 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic5 _ _ _ Shared03.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1389 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic6 _ _ _ fact1388 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1390 : ¬(T2Space (sp26)) :=
  propLogic5 _ _ _ Shared03.fact420 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1391 : ¬(T2Space (sp6)) :=
  propLogic6 _ _ _ fact1390 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1392 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic6 _ _ _ fact1361 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic6 _ _ _ fact1363 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic6 _ _ _ fact1365 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic6 _ _ _ fact727 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1396 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact1002 fact729 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic6 _ _ _ fact731 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic6 _ _ _ fact733 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact989 fact735 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1400 : CompactSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact1224 fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1401 : LocallyCompactSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact978 fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1402 : ¬(PrespectralSpace (sp6)) :=
  propLogic1 _ _ _ Shared03.fact974 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1403 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact985 fact743 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic1 _ _ _ Shared00.fact1168 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic5 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1406 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic6 _ _ _ fact1405 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1407 : ¬(Finite (sp26)) :=
  propLogic5 _ _ _ Shared03.fact411 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1408 : ¬(Finite (sp6)) :=
  propLogic6 _ _ _ fact1407 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1409 : ¬(Countable (sp6)) :=
  propLogic6 _ _ _ fact749 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1410 : FirstCountableTopology (sp6) :=
  propLogic15 _ _ _ Shared03.fact993 fact751 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1411 : ¬(SecondCountableTopology (sp6)) :=
  propLogic6 _ _ _ fact753 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1412 : BaireSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact982 fact1382 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1413 : T0Space (sp6) :=
  propLogic15 _ _ _ Shared03.fact969 fact756 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp26)))
private theorem fact1414 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic10 _ _ _ Shared03.fact995 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1415 : ¬(T1Space (sp27)) :=
  propLogic5 _ _ _ Shared03.fact419 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1416 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic5 _ _ _ Shared03.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1417 : ¬(T2Space (sp27)) :=
  propLogic5 _ _ _ Shared03.fact420 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1418 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic5 _ _ _ Shared03.fact410 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1419 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic5 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1420 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic5 _ _ _ Shared03.fact418 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1421 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic10 _ _ _ Shared03.fact972 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1422 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic14 _ _ _ Shared03.fact1002 Shared03.fact414 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1423 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic10 _ _ _ Shared03.fact975 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1424 : TopologyByExample.CSpace (sp27) :=
  propLogic14 _ _ _ Shared03.fact977 Shared03.fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1425 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic14 _ _ _ Shared03.fact989 Shared03.fact408 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1426 : CompactSpace (sp27) :=
  propLogic14 _ _ _ Shared03.fact1224 Shared03.fact405 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1427 : LocallyCompactSpace (sp27) :=
  propLogic14 _ _ _ Shared03.fact978 Shared03.fact407 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1428 : ¬(PrespectralSpace (sp27)) :=
  propLogic10 _ _ _ Shared03.fact974 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1429 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic14 _ _ _ Shared03.fact985 Shared03.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1430 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic10 _ _ _ Shared00.fact1168 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1431 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic5 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1432 : ¬(Finite (sp27)) :=
  propLogic5 _ _ _ Shared03.fact411 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1433 : ¬(Countable (sp27)) :=
  propLogic5 _ _ _ Shared03.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1434 : FirstCountableTopology (sp27) :=
  propLogic14 _ _ _ Shared03.fact993 Shared03.fact412 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1435 : ¬(SecondCountableTopology (sp27)) :=
  propLogic5 _ _ _ Shared03.fact416 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1436 : BaireSpace (sp27) :=
  propLogic14 _ _ _ Shared03.fact982 Shared03.fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1437 : T0Space (sp27) :=
  propLogic14 _ _ _ Shared03.fact969 Shared03.fact415 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1438 : TopologyByExample.ScatteredSpace (sp52) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1439 : T0Space (sp52) :=
  propLogic11 _ _ fact1438 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp52)))
private theorem fact1440 : AlexandrovDiscrete (sp52) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1441 : TopologyByExample.TDSpace (sp52) :=
  propLogic24 _ _ _ fact1439 fact1440 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp52)))
private theorem fact1442 : PreirreducibleSpace (sp52) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1443 : ∀ S : Set (Set (sp52)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic12 _ _ fact1442 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp52)))
private theorem fact1444 : ¬(Countable (sp52)) :=
  have h3024 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3024
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3024
    exact (not_countable))
private theorem fact1445 : ¬(DiscreteTopology (sp52)) :=
  propLogic23 _ _ _ fact1443 fact1444 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp52)) (h1 := h1))
private theorem fact1446 : ¬(T1Space (sp52)) :=
  propLogic33 _ _ _ fact1440 fact1445 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp52)))
private theorem fact1447 : FirstCountableTopology (sp52) :=
  propLogic11 _ _ fact1440 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp52)))
private theorem fact1448 : ¬(Finite (sp52)) :=
  have h3034 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3034
  have h3035 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3034
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3035
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3034
    let h_infinite := h3035
    exact (Infinite.not_finite))
private theorem fact1449 : ¬(Subsingleton (sp52)) :=
  propLogic20 _ _ fact1448 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp52)))
private theorem fact1450 : ¬(T2Space (sp52)) :=
  propLogic33 _ _ _ fact1442 fact1449 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp52)))
private theorem fact1451 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp52)) :=
  propLogic33 _ _ _ fact1447 fact1450 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp52)))
private theorem fact1452 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic3 _ _ fact1451 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp52)))
private theorem fact1453 : TopologyByExample.DSpace (sp52) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1454 : TopologyByExample.BSpace (sp52) :=
  propLogic11 _ _ fact1440 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp52)))
private theorem fact1455 : TopologyByExample.CSpace (sp52) :=
  propLogic11 _ _ fact1454 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp52)))
private theorem fact1456 : TopologyByExample.SoberSpace (sp52) :=
  propLogic32 _ _ _ fact1455 fact1453 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp52)))
private theorem fact1457 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic11 _ _ fact1456 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact1458 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic32 _ _ _ fact1455 fact1453 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp52)))
private theorem fact1459 : LocallyCompactSpace (sp52) :=
  propLogic11 _ _ fact1440 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp52)))
private theorem fact1460 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic12 _ _ fact1459 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp52)))
private theorem fact1461 : ¬(LindelofSpace (sp52)) :=
  have h3057 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3057
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3057
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1462 : ¬(SigmaCompactSpace (sp52)) :=
  propLogic20 _ _ fact1461 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp52)))
private theorem fact1463 : ¬(CompactSpace (sp52)) :=
  propLogic3 _ _ fact1462 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp52)))
private theorem fact1464 : PrespectralSpace (sp52) :=
  propLogic11 _ _ fact1454 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp52)))
private theorem fact1465 : TopologyByExample.CoherentSpace (sp52) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic123 _ _ _ _ fact1440 fact1453 fact1448 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp52)))
private theorem fact1467 : LocallyConnectedSpace (sp52) :=
  propLogic11 _ _ fact1442 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp52)))
private theorem fact1468 : ¬(TopologyByExample.CountablyMetacompactSpace (sp52)) :=
  have h3070 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3070
  have h3071 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3070
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3071
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3070
    let h_infinite := h3071
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1469 : ¬(TopologyByExample.CountablyParacompactSpace (sp52)) :=
  propLogic20 _ _ fact1468 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp52)))
private theorem fact1470 : ¬(PerfectlyNormalSpace (sp52)) :=
  propLogic20 _ _ fact1469 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp52)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic33 _ _ _ fact1467 fact1470 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp52)))
private theorem fact1472 : ¬(SecondCountableTopology (sp52)) :=
  propLogic20 _ _ fact1461 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp52)))
private theorem fact1473 : BaireSpace (sp52) :=
  propLogic12 _ _ fact1438 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp52)))
private theorem fact1474 : TopologyByExample.TDSpace (sp64) :=
  propLogic40 _ _ Shared01.fact498 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1475 : ¬(T1Space (sp64)) :=
  have _h3082 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3085 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1477 : ¬(T2Space (sp64)) :=
  have _h3088 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1478 : TopologyByExample.DSpace (sp64) :=
  propLogic40 _ _ Shared01.fact484 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1479 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic40 _ _ Shared01.fact502 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1480 : TopologyByExample.SoberSpace (sp64) :=
  propLogic40 _ _ Shared01.fact497 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic18 _ _ Shared01.fact456 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic98 _ _ _ Shared01.fact494 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic39 _ _ Shared01.fact463 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic39 _ _ Shared01.fact472 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1485 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic40 _ _ Shared01.fact479 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1486 : ¬(CompactSpace (sp64)) :=
  propLogic39 _ _ Shared01.fact476 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1487 : LocallyCompactSpace (sp64) :=
  propLogic40 _ _ Shared01.fact490 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1488 : ¬(PrespectralSpace (sp64)) :=
  propLogic39 _ _ Shared01.fact477 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1489 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic40 _ _ Shared01.fact475 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic39 _ _ Shared01.fact492 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3117 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1492 : ¬(Finite (sp64)) :=
  propLogic39 _ _ Shared01.fact486 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1493 : ¬(Countable (sp64)) :=
  propLogic39 _ _ Shared01.fact482 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1494 : FirstCountableTopology (sp64) :=
  propLogic40 _ _ Shared01.fact489 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1495 : SecondCountableTopology (sp64) :=
  propLogic40 _ _ Shared01.fact495 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1496 : BaireSpace (sp64) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1497 : T0Space (sp64) :=
  propLogic40 _ _ Shared01.fact500 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1498 : TopologyByExample.TDSpace (sp66) :=
  propLogic40 _ _ Shared01.fact498 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1499 : ¬(T1Space (sp66)) :=
  have _h3134 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3137 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1501 : ¬(T2Space (sp66)) :=
  have _h3140 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1502 : TopologyByExample.DSpace (sp66) :=
  propLogic40 _ _ Shared01.fact484 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1503 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic40 _ _ Shared01.fact502 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1504 : TopologyByExample.SoberSpace (sp66) :=
  propLogic40 _ _ Shared01.fact497 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1505 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic39 _ _ Shared01.fact456 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1506 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic39 _ _ Shared01.fact494 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1507 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic39 _ _ Shared01.fact463 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1508 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic39 _ _ Shared01.fact472 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1509 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic40 _ _ Shared01.fact479 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1510 : CompactSpace (sp66) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1511 : LocallyCompactSpace (sp66) :=
  propLogic40 _ _ Shared01.fact490 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1512 : ¬(PrespectralSpace (sp66)) :=
  propLogic39 _ _ Shared01.fact477 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1513 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic40 _ _ Shared01.fact475 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1514 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic39 _ _ Shared01.fact492 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1515 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3169 : Nonempty (ℝ × ℝ) := condition332
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1516 : ¬(Finite (sp66)) :=
  propLogic39 _ _ Shared01.fact486 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1517 : ¬(Countable (sp66)) :=
  propLogic39 _ _ Shared01.fact482 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1518 : FirstCountableTopology (sp66) :=
  propLogic40 _ _ Shared01.fact489 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1519 : SecondCountableTopology (sp66) :=
  propLogic40 _ _ Shared01.fact495 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1520 : BaireSpace (sp66) :=
  propLogic40 _ _ Shared01.fact469 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1521 : T0Space (sp66) :=
  propLogic40 _ _ Shared01.fact500 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1522 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact134 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1523 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic4 _ _ _ fact1522 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1524 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared01.fact953 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1525 : ¬(T1Space (sp18)) :=
  propLogic4 _ _ _ fact1524 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic17 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1527 : ¬(T2Space (sp18)) :=
  propLogic17 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1528 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact116 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1529 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic4 _ _ _ fact1528 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact229 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact230 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic17 _ _ _ Shared03.fact142 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact149 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact148 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1536 : RegularSpace (OnePoint ℕ) :=
  propLogic102 _ _ _ _ Shared03.fact261 Shared03.fact282 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact1537 : CompactSpace (OnePoint ℕ) :=
  propLogic8 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1538 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic11 _ _ fact1537 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1539 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic13 _ _ _ fact1536 fact1538 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1540 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic12 _ _ fact1539 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint ℕ)))
private theorem fact1541 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1540 Shared03.fact269 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1542 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact1541 Shared03.fact112 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1543 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic42 _ _ _ fact1542 Shared03.fact184 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1544 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic125 _ _ _ Shared03.fact265 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1545 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic4 _ _ _ fact1544 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1546 : ¬(CompactSpace (sp18)) :=
  propLogic4 _ _ _ fact1545 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1547 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1539 Shared03.fact267 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1548 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact1547 Shared03.fact111 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1549 : LocallyCompactSpace (sp18) :=
  propLogic42 _ _ _ fact1548 Shared03.fact183 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1550 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact98 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1551 : ¬(PrespectralSpace (sp18)) :=
  propLogic4 _ _ _ fact1550 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1552 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic86 _ _ _ _ _ _ _ _ _ _ Shared03.fact261 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1553 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1552 Shared03.fact263 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1554 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact1553 Shared03.fact106 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1555 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic42 _ _ _ fact1554 Shared01.fact6 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic125 _ _ _ Shared03.fact277 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1557 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic4 _ _ _ fact1556 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1558 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic4 _ _ _ fact1557 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1559 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic17 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1560 : ¬(Finite (sp18)) :=
  propLogic17 _ _ _ Shared03.fact203 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1561 : Countable (OnePoint ℕ) :=
  propLogic40 _ _ Shared03.fact270 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact1562 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1561 Shared03.fact270 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1563 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact1562 Shared03.fact114 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1564 : Countable (sp18) :=
  propLogic42 _ _ _ fact1563 Shared03.fact194 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1565 : ¬(FirstCountableTopology (sp18)) :=
  propLogic17 _ _ _ Shared03.fact141 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1566 : ¬(SecondCountableTopology (sp18)) :=
  propLogic17 _ _ _ Shared03.fact225 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1567 : ¬(BaireSpace (sp18)) :=
  propLogic17 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1568 : T0Space (OnePoint ℕ) :=
  propLogic40 _ _ Shared03.fact280 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact1569 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1568 Shared03.fact280 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1570 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact1569 Shared03.fact118 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1571 : T0Space (sp18) :=
  propLogic42 _ _ _ fact1570 Shared03.fact243 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1572 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic4 _ _ _ fact1522 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1573 : ¬(T1Space (sp39)) :=
  propLogic4 _ _ _ fact1524 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1575 : ¬(T2Space (sp39)) :=
  propLogic17 _ _ _ Shared03.fact749 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1576 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic4 _ _ _ fact1528 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1577 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact671 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1578 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact672 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic17 _ _ _ Shared03.fact666 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact701 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact674 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact673 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1583 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic42 _ _ _ fact1542 Shared03.fact691 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1584 : ¬(CompactSpace (sp39)) :=
  propLogic4 _ _ _ fact1545 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1585 : LocallyCompactSpace (sp39) :=
  propLogic42 _ _ _ fact1548 Shared03.fact690 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1586 : ¬(PrespectralSpace (sp39)) :=
  propLogic4 _ _ _ fact1550 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1587 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic42 _ _ _ fact1554 Shared02.fact431 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic4 _ _ _ fact1557 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1589 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact753 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1590 : ¬(Finite (sp39)) :=
  propLogic17 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1591 : Countable (sp39) :=
  propLogic42 _ _ _ fact1563 Shared03.fact676 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1592 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3328 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3327 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic103 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact270 Shared03.fact254 h3328
    exact h3327
private theorem fact1593 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic40 _ _ Shared03.fact272 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1594 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3331 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3326 : FirstCountableTopology (OnePoint ℕ) := propLogic24 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1592 fact1593 h3331
    exact h3326
private theorem fact1595 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1594 Shared03.fact276 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1596 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact1595 Shared03.fact123 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1597 : FirstCountableTopology (sp39) :=
  propLogic42 _ _ _ fact1596 Shared03.fact696 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1598 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic104 _ _ _ _ _ _ _ _ Shared03.fact254 Shared03.fact270 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1599 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic11 _ _ fact1598 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1600 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1599 Shared03.fact275 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1601 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact1600 Shared03.fact122 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1602 : SecondCountableTopology (sp39) :=
  propLogic42 _ _ _ fact1601 Shared03.fact695 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1603 : ¬(BaireSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1604 : T0Space (sp39) :=
  propLogic42 _ _ _ fact1570 Shared03.fact708 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1605 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact135 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1606 : ¬(T1Space (sp25)) :=
  propLogic10 _ _ _ Shared03.fact137 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1607 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact126 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1608 : ¬(T2Space (sp25)) :=
  propLogic10 _ _ _ Shared03.fact138 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1609 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact117 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1610 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact139 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1611 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact133 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1612 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic10 _ _ _ Shared03.fact101 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1613 : T1Space (OnePoint ℕ) :=
  propLogic40 _ _ Shared03.fact273 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1614 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic12 _ _ fact1613 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1615 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic2 _ _ Shared03.fact265 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1616 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic25 _ _ _ fact1613 fact1615 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1617 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic27 _ _ _ fact1614 fact1616 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1618 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic126 _ _ _ fact1617 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1619 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic5 _ _ _ fact1618 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1620 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1621 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic27 _ _ _ fact1614 fact1616 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1622 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic126 _ _ _ fact1621 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1623 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic5 _ _ _ fact1622 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1624 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact113 fact1541 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1625 : ¬(CompactSpace (sp25)) :=
  propLogic5 _ _ _ fact1544 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1626 : LocallyCompactSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact127 fact1547 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1627 : ¬(PrespectralSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1628 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact107 fact1553 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1629 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact129 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1630 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1631 : ¬(Finite (sp25)) :=
  propLogic10 _ _ _ Shared03.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1632 : Countable (sp25) :=
  propLogic14 _ _ _ Shared03.fact115 fact1562 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1633 : FirstCountableTopology (sp25) :=
  propLogic14 _ _ _ Shared03.fact124 fact1595 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1634 : SecondCountableTopology (sp25) :=
  propLogic14 _ _ _ Shared03.fact130 fact1600 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1635 : BaireSpace (OnePoint ℕ) :=
  propLogic81 _ _ Shared03.fact259 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1636 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1635 Shared03.fact259 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1637 : BaireSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact103 fact1636 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1638 : T0Space (sp25) :=
  propLogic14 _ _ _ Shared03.fact136 fact1569 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1639 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact135 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1640 : ¬(T1Space (sp32)) :=
  propLogic10 _ _ _ Shared03.fact137 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1641 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact126 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1642 : ¬(T2Space (sp32)) :=
  propLogic10 _ _ _ Shared03.fact138 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1643 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact117 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1644 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact139 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1645 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact133 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1646 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic10 _ _ _ Shared03.fact101 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1647 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic5 _ _ _ fact1617 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1648 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1649 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic5 _ _ _ fact1621 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1650 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic14 _ _ _ Shared03.fact113 fact1540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1651 : CompactSpace (sp32) :=
  propLogic14 _ _ _ Shared03.fact109 fact1537 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1652 : LocallyCompactSpace (sp32) :=
  propLogic14 _ _ _ Shared03.fact127 fact1539 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1653 : ¬(PrespectralSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1654 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic14 _ _ _ Shared03.fact107 fact1552 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1655 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact129 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1656 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic10 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1657 : ¬(Finite (sp32)) :=
  propLogic10 _ _ _ Shared03.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1658 : Countable (sp32) :=
  propLogic14 _ _ _ Shared03.fact115 fact1561 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1659 : FirstCountableTopology (sp32) :=
  propLogic14 _ _ _ Shared03.fact124 fact1594 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1660 : SecondCountableTopology (sp32) :=
  propLogic14 _ _ _ Shared03.fact130 fact1599 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1661 : BaireSpace (sp32) :=
  propLogic14 _ _ _ Shared03.fact103 fact1635 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1662 : T0Space (sp32) :=
  propLogic14 _ _ _ Shared03.fact136 fact1568 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1663 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact79 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1664 : ¬(T1Space (sp33)) :=
  propLogic4 _ _ _ Shared03.fact419 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1665 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic4 _ _ _ Shared03.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1666 : ¬(T2Space (sp33)) :=
  propLogic4 _ _ _ Shared03.fact420 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1667 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic4 _ _ _ Shared03.fact410 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1668 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic4 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1669 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic4 _ _ _ Shared03.fact418 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1670 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic17 _ _ _ Shared03.fact37 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1671 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic42 _ _ _ Shared03.fact414 Shared03.fact78 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1672 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1673 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1674 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact43 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1675 : ¬(CompactSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact67 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1676 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact44 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1677 : ¬(PrespectralSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact58 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1678 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic42 _ _ _ Shared03.fact404 Shared03.fact53 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1679 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic17 _ _ _ Shared03.fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1680 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic4 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1681 : ¬(Finite (sp33)) :=
  propLogic4 _ _ _ Shared03.fact411 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1682 : ¬(Countable (sp33)) :=
  propLogic4 _ _ _ Shared03.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1683 : FirstCountableTopology (sp33) :=
  propLogic42 _ _ _ Shared03.fact412 Shared03.fact71 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1684 : ¬(SecondCountableTopology (sp33)) :=
  propLogic4 _ _ _ Shared03.fact416 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1685 : ¬(BaireSpace (sp33)) :=
  propLogic17 _ _ _ Shared02.fact513 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1686 : T0Space (sp33) :=
  propLogic42 _ _ _ Shared03.fact415 Shared03.fact30 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1687 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic4 _ _ _ fact1523 («conditional_rule.sum-t-d» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1688 : ¬(T1Space (sp5)) :=
  propLogic17 _ _ _ Shared01.fact810 («conditional_rule.sum-t1» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1689 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact832 («conditional_rule.sum-kc-space» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1690 : ¬(T2Space (sp5)) :=
  propLogic17 _ _ _ Shared01.fact841 («conditional_rule.sum-t2» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1691 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic4 _ _ _ fact1529 («conditional_rule.sum-d-space» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1692 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic4 _ _ _ fact1530 («conditional_rule.sum-well-filtered» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1693 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic4 _ _ _ fact1531 («conditional_rule.sum-sober» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1694 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic4 _ _ _ fact1532 («conditional_rule.sum-alexandrov» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1695 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic4 _ _ _ fact1533 («conditional_rule.sum-scott» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1696 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic4 _ _ _ fact1534 («conditional_rule.sum-b-space» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1697 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic4 _ _ _ fact1535 («conditional_rule.sum-c-space» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1698 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic42 _ _ _ fact1543 Shared03.fact176 («conditional_rule.sum-core-compact» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1699 : ¬(CompactSpace (sp5)) :=
  propLogic4 _ _ _ fact1546 («conditional_rule.sum-compact» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1700 : LocallyCompactSpace (sp5) :=
  propLogic42 _ _ _ fact1549 Shared03.fact175 («conditional_rule.sum-locally-compact» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1701 : ¬(PrespectralSpace (sp5)) :=
  propLogic4 _ _ _ fact1551 («conditional_rule.sum-compact-open-basis» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1702 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic17 _ _ _ Shared03.fact157 («conditional_rule.sum-coherent» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1703 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic17 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1704 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact846 («conditional_rule.sum-zero-dimensional» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1705 : ¬(Finite (sp5)) :=
  propLogic17 _ _ _ Shared00.fact489 («conditional_rule.sum-finite» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1706 : Countable (sp5) :=
  propLogic42 _ _ _ fact1564 Shared03.fact191 («conditional_rule.sum-countable» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1707 : ¬(FirstCountableTopology (sp5)) :=
  propLogic4 _ _ _ fact1565 («conditional_rule.sum-first-countable» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1708 : ¬(SecondCountableTopology (sp5)) :=
  propLogic4 _ _ _ fact1566 («conditional_rule.sum-second-countable» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1709 : ¬(BaireSpace (sp5)) :=
  propLogic4 _ _ _ fact1567 («conditional_rule.sum-baire» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1710 : T0Space (sp5) :=
  propLogic42 _ _ _ fact1571 Shared03.fact239 («conditional_rule.sum-t0» (X := (sp18)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1711 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact181 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1712 : ¬(T1Space (sp0)) :=
  propLogic10 _ _ _ Shared02.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1713 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1714 : ¬(T2Space (sp0)) :=
  propLogic10 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1715 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact144 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1716 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact196 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1717 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact179 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1718 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic10 _ _ _ Shared02.fact85 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1719 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact168 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1720 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact93 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1721 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact98 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1722 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact131 fact1624 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1723 : ¬(CompactSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact114 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1724 : LocallyCompactSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact159 fact1626 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1725 : ¬(PrespectralSpace (sp0)) :=
  propLogic5 _ _ _ fact1627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1726 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact108 fact1628 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1727 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact163 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1728 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic10 _ _ _ Shared02.fact197 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1729 : ¬(Finite (sp0)) :=
  propLogic10 _ _ _ Shared02.fact147 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1730 : Countable (sp0) :=
  propLogic14 _ _ _ Shared02.fact139 fact1632 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1731 : ¬(FirstCountableTopology (sp0)) :=
  propLogic10 _ _ _ Shared02.fact152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1732 : ¬(SecondCountableTopology (sp0)) :=
  propLogic10 _ _ _ Shared02.fact173 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1733 : BaireSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact94 fact1637 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1734 : T0Space (sp0) :=
  propLogic14 _ _ _ Shared02.fact190 fact1638 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1735 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact173 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1736 : ¬(T1Space (sp2)) :=
  propLogic10 _ _ _ Shared01.fact178 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1737 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1738 : ¬(T2Space (sp2)) :=
  propLogic10 _ _ _ Shared01.fact179 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1739 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact143 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1740 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact181 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1741 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact169 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1742 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic10 _ _ _ Shared01.fact105 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1743 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact162 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1744 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact108 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1745 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1746 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic14 _ _ _ Shared01.fact133 fact1650 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1747 : CompactSpace (sp2) :=
  propLogic14 _ _ _ Shared01.fact123 fact1651 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1748 : LocallyCompactSpace (sp2) :=
  propLogic14 _ _ _ Shared01.fact156 fact1652 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1749 : ¬(PrespectralSpace (sp2)) :=
  propLogic5 _ _ _ fact1653 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1750 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic14 _ _ _ Shared01.fact118 fact1654 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1751 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1752 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact182 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1753 : ¬(Finite (sp2)) :=
  propLogic10 _ _ _ Shared01.fact147 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1754 : Countable (sp2) :=
  propLogic14 _ _ _ Shared01.fact140 fact1658 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1755 : ¬(FirstCountableTopology (sp2)) :=
  propLogic10 _ _ _ Shared01.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1756 : ¬(SecondCountableTopology (sp2)) :=
  propLogic10 _ _ _ Shared01.fact165 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1757 : BaireSpace (sp2) :=
  propLogic14 _ _ _ Shared01.fact109 fact1661 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1758 : T0Space (sp2) :=
  propLogic14 _ _ _ Shared01.fact177 fact1662 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1759 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic4 _ _ _ fact1663 («conditional_rule.sum-t-d» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1760 : ¬(T1Space (sp13)) :=
  propLogic17 _ _ _ Shared01.fact810 («conditional_rule.sum-t1» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1761 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic17 _ _ _ Shared01.fact832 («conditional_rule.sum-kc-space» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1762 : ¬(T2Space (sp13)) :=
  propLogic17 _ _ _ Shared01.fact841 («conditional_rule.sum-t2» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1763 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic4 _ _ _ fact1667 («conditional_rule.sum-d-space» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1764 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic4 _ _ _ fact1668 («conditional_rule.sum-well-filtered» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1765 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic4 _ _ _ fact1669 («conditional_rule.sum-sober» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1766 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic4 _ _ _ fact1670 («conditional_rule.sum-alexandrov» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1767 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic42 _ _ _ fact1671 Shared03.fact1196 («conditional_rule.sum-scott» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1768 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic4 _ _ _ fact1672 («conditional_rule.sum-b-space» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1769 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic4 _ _ _ fact1673 («conditional_rule.sum-c-space» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1770 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic4 _ _ _ fact1674 («conditional_rule.sum-core-compact» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1771 : ¬(CompactSpace (sp13)) :=
  propLogic4 _ _ _ fact1675 («conditional_rule.sum-compact» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1772 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic4 _ _ _ fact1676 («conditional_rule.sum-locally-compact» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1773 : ¬(PrespectralSpace (sp13)) :=
  propLogic4 _ _ _ fact1677 («conditional_rule.sum-compact-open-basis» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1774 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic17 _ _ _ Shared03.fact157 («conditional_rule.sum-coherent» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1775 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic17 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1776 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic17 _ _ _ Shared01.fact846 («conditional_rule.sum-zero-dimensional» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1777 : ¬(Finite (sp13)) :=
  propLogic17 _ _ _ Shared00.fact489 («conditional_rule.sum-finite» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1778 : ¬(Countable (sp13)) :=
  propLogic4 _ _ _ fact1682 («conditional_rule.sum-countable» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1779 : FirstCountableTopology (sp13) :=
  propLogic42 _ _ _ fact1683 Shared03.fact827 («conditional_rule.sum-first-countable» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1780 : ¬(SecondCountableTopology (sp13)) :=
  propLogic4 _ _ _ fact1684 («conditional_rule.sum-second-countable» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1781 : ¬(BaireSpace (sp13)) :=
  propLogic4 _ _ _ fact1685 («conditional_rule.sum-baire» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1782 : T0Space (sp13) :=
  propLogic42 _ _ _ fact1686 Shared03.fact239 («conditional_rule.sum-t0» (X := (sp33)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1783 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact81 («conditional_rule.sum-t-d» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1784 : ¬(T1Space (sp1)) :=
  propLogic17 _ _ _ Shared03.fact82 («conditional_rule.sum-t1» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1785 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact84 («conditional_rule.sum-kc-space» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1786 : ¬(T2Space (sp1)) :=
  propLogic17 _ _ _ Shared03.fact96 («conditional_rule.sum-t2» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1787 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic4 _ _ _ fact1318 («conditional_rule.sum-d-space» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1788 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic4 _ _ _ fact1320 («conditional_rule.sum-well-filtered» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1789 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic4 _ _ _ fact1322 («conditional_rule.sum-sober» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1790 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic17 _ _ _ Shared03.fact39 («conditional_rule.sum-alexandrov» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1791 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic42 _ _ _ fact1326 Shared03.fact93 («conditional_rule.sum-scott» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1792 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact48 («conditional_rule.sum-b-space» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1793 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact51 («conditional_rule.sum-c-space» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1794 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact64 («conditional_rule.sum-core-compact» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1795 : CompactSpace (sp1) :=
  propLogic42 _ _ _ fact1333 Shared03.fact57 («conditional_rule.sum-compact» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1796 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact86 («conditional_rule.sum-locally-compact» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1797 : ¬(PrespectralSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1798 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic4 _ _ _ fact1339 («conditional_rule.sum-coherent» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1799 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact76 («conditional_rule.sum-noetherian» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1800 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic17 _ _ _ Shared03.fact97 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1801 : ¬(Finite (sp1)) :=
  propLogic17 _ _ _ Shared03.fact70 («conditional_rule.sum-finite» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1802 : ¬(Countable (sp1)) :=
  propLogic17 _ _ _ Shared03.fact66 («conditional_rule.sum-countable» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1803 : FirstCountableTopology (sp1) :=
  propLogic42 _ _ _ fact1349 Shared03.fact73 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1804 : ¬(SecondCountableTopology (sp1)) :=
  propLogic4 _ _ _ fact1351 («conditional_rule.sum-second-countable» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1805 : BaireSpace (sp1) :=
  propLogic42 _ _ _ fact1353 Shared03.fact49 («conditional_rule.sum-baire» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1806 : T0Space (sp1) :=
  propLogic42 _ _ _ fact1355 Shared03.fact95 («conditional_rule.sum-t0» (X := (sp4)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1807 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact81 («conditional_rule.sum-t-d» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1808 : ¬(T1Space (sp3)) :=
  propLogic17 _ _ _ Shared03.fact82 («conditional_rule.sum-t1» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1809 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact84 («conditional_rule.sum-kc-space» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1810 : ¬(T2Space (sp3)) :=
  propLogic17 _ _ _ Shared03.fact96 («conditional_rule.sum-t2» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1811 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic4 _ _ _ fact1392 («conditional_rule.sum-d-space» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1812 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic4 _ _ _ fact1393 («conditional_rule.sum-well-filtered» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1813 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic4 _ _ _ fact1394 («conditional_rule.sum-sober» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1814 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic17 _ _ _ Shared03.fact39 («conditional_rule.sum-alexandrov» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1815 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic42 _ _ _ fact1396 Shared03.fact93 («conditional_rule.sum-scott» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1816 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact48 («conditional_rule.sum-b-space» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1817 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact51 («conditional_rule.sum-c-space» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1818 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact64 («conditional_rule.sum-core-compact» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1819 : CompactSpace (sp3) :=
  propLogic42 _ _ _ fact1400 Shared03.fact57 («conditional_rule.sum-compact» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1820 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact86 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1821 : ¬(PrespectralSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1822 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic42 _ _ _ fact1403 Shared03.fact55 («conditional_rule.sum-coherent» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1823 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact76 («conditional_rule.sum-noetherian» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1824 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic17 _ _ _ Shared03.fact97 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1825 : ¬(Finite (sp3)) :=
  propLogic17 _ _ _ Shared03.fact70 («conditional_rule.sum-finite» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1826 : ¬(Countable (sp3)) :=
  propLogic17 _ _ _ Shared03.fact66 («conditional_rule.sum-countable» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1827 : FirstCountableTopology (sp3) :=
  propLogic42 _ _ _ fact1410 Shared03.fact73 («conditional_rule.sum-first-countable» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1828 : ¬(SecondCountableTopology (sp3)) :=
  propLogic4 _ _ _ fact1411 («conditional_rule.sum-second-countable» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1829 : BaireSpace (sp3) :=
  propLogic42 _ _ _ fact1412 Shared03.fact49 («conditional_rule.sum-baire» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1830 : T0Space (sp3) :=
  propLogic42 _ _ _ fact1413 Shared03.fact95 («conditional_rule.sum-t0» (X := (sp6)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
-- 10000000000010000000000: sum(opc-rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact2, fact3, fact4, fact6, fact7, fact8, fact9, fact12, fact14, fact19, fact20, fact24, fact26, fact27, fact29, fact30, fact32, fact35, fact37, fact38, fact39, fact40, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4097 : Nat).testBit i.val) :=
  Core.mk_realises 4097 (dec_true fact2) (dec_false fact3) (dec_false fact4) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact12) (dec_false fact14) (dec_false fact19) (dec_false fact20) (dec_false fact24) (dec_true fact26) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact35) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4097 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact44, realises15⟩
-- 10001000000010000000000: sum(opc-rationals, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact45, fact46, fact47, fact48, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4113 : Nat).testBit i.val) :=
  Core.mk_realises 4113 (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4113 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact69, realises17⟩
-- 11001000000010000000000: sum(opc-rationals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4115 : Nat).testBit i.val) :=
  Core.mk_realises 4115 (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4115 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact93, realises18⟩
-- 00001110000010000000000: sum(spec-reals, product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact94, fact95, fact99, fact101, fact103, fact106, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208 : Nat).testBit i.val) :=
  Core.mk_realises 4208 (dec_false fact94) (dec_false fact95) (dec_false fact99) (dec_false fact101) (dec_true fact103) (dec_true fact106) (dec_true fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_true fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact141, realises21⟩
-- 10001110000010000000000: open-extension(product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact143, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4209 : Nat).testBit i.val) :=
  Core.mk_realises 4209 (dec_true fact143) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact167, realises22⟩
-- 11001110000010000000000: product(opc-rationals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact142, fact168, fact98, fact100, fact102, fact105, fact104, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true fact142) (dec_true fact168) (dec_false fact98) (dec_false fact100) (dec_true fact102) (dec_true fact105) (dec_true fact104) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_true fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact140, realises23⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact170, fact172, fact174, fact176, fact178, fact180, fact182, fact183, fact184, fact185, fact186, fact188, fact189, fact191, fact192, fact194, fact195, fact196, fact197, fact198, fact200, fact202, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact170) (dec_true fact172) (dec_false fact174) (dec_false fact176) (dec_true fact178) (dec_true fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact206, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact207, fact208, fact210, fact211, fact212, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact207) (dec_true fact208) (dec_true fact210) (dec_false fact211) (dec_true fact212) (dec_true fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact233, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact257, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact281, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact305, realises83⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact329, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact330, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact330) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_true fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact356, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact380, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact404, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact428, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact429, fact430, fact431, fact432, fact434, fact437, fact438, fact439, fact442, fact444, fact446, fact448, fact450, fact452, fact454, fact456, fact458, fact459, fact460, fact462, fact464, fact466, fact468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact434) (dec_true fact437) (dec_true fact438) (dec_false fact439) (dec_false fact442) (dec_false fact444) (dec_false fact446) (dec_false fact448) (dec_true fact450) (dec_false fact452) (dec_false fact454) (dec_false fact456) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact462) (dec_false fact464) (dec_false fact466) (dec_false fact468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact470, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact471, fact472, fact473, fact474, fact433, fact436, fact435, fact475, fact441, fact443, fact445, fact447, fact449, fact451, fact453, fact455, fact457, fact476, fact477, fact461, fact463, fact465, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact433) (dec_true fact436) (dec_true fact435) (dec_false fact475) (dec_false fact441) (dec_false fact443) (dec_false fact445) (dec_false fact447) (dec_true fact449) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_false fact457) (dec_false fact476) (dec_false fact477) (dec_true fact461) (dec_false fact463) (dec_false fact465) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact469, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_true fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact501, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact169, fact171, fact173, fact175, fact177, fact179, fact181, fact502, fact503, fact504, fact505, fact187, fact506, fact190, fact507, fact193, fact508, fact509, fact510, fact511, fact199, fact201, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact169) (dec_true fact171) (dec_false fact173) (dec_false fact175) (dec_true fact177) (dec_true fact179) (dec_false fact181) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact187) (dec_false fact506) (dec_false fact190) (dec_false fact507) (dec_true fact193) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_false fact199) (dec_false fact201) (dec_false fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact205, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact520, fact522, fact525, fact526, fact530, fact531, fact532, fact534, fact535, fact539, fact540, fact544, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_true fact516) (dec_true fact517) (dec_true fact518) (dec_false fact520) (dec_false fact522) (dec_false fact525) (dec_false fact526) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact534) (dec_true fact535) (dec_false fact539) (dec_false fact540) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact549, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact550) (dec_true fact551) (dec_true fact552) (dec_false fact553) (dec_true fact554) (dec_true fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact573, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact597, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact599, fact601, fact602, fact603, fact605, fact607, fact609, fact611, fact613, fact615, fact617, fact619, fact620, fact622, fact624, fact626, fact628, fact629, fact631, fact633, fact635, fact637, fact639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact599) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact605) (dec_false fact607) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_false fact619) (dec_true fact620) (dec_false fact622) (dec_false fact624) (dec_true fact626) (dec_false fact628) (dec_false fact629) (dec_false fact631) (dec_true fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact641, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact598, fact642, fact643, fact644, fact604, fact606, fact608, fact610, fact612, fact614, fact616, fact618, fact645, fact621, fact623, fact625, fact627, fact646, fact630, fact632, fact634, fact636, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact598) (dec_true fact642) (dec_false fact643) (dec_false fact644) (dec_true fact604) (dec_false fact606) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact618) (dec_true fact645) (dec_false fact621) (dec_false fact623) (dec_true fact625) (dec_false fact627) (dec_false fact646) (dec_false fact630) (dec_true fact632) (dec_false fact634) (dec_false fact636) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact640, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact670, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact694, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_true fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact718, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨fact1, fact0, fact209, fact5, fact49, fact213, fact21, fact11, fact13, fact18, fact17, fact23, fact25, fact22, fact28, fact224, fact31, fact34, fact36, fact15, fact10, fact16, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true fact1) (dec_true fact0) (dec_true fact209) (dec_false fact5) (dec_true fact49) (dec_true fact213) (dec_true fact21) (dec_false fact11) (dec_false fact13) (dec_false fact18) (dec_false fact17) (dec_false fact23) (dec_true fact25) (dec_false fact22) (dec_false fact28) (dec_true fact224) (dec_false fact31) (dec_false fact34) (dec_false fact36) (dec_true fact15) (dec_false fact10) (dec_false fact16) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, fact43, realises192⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact728, fact730, fact732, fact734, fact736, fact738, fact740, fact742, fact744, fact746, fact747, fact748, fact750, fact752, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact728) (dec_true fact730) (dec_false fact732) (dec_false fact734) (dec_true fact736) (dec_true fact738) (dec_true fact740) (dec_true fact742) (dec_true fact744) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact750) (dec_true fact752) (dec_false fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact757, realises317⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact781, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact783, fact786, fact787, fact788, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact798, fact800, fact802, fact804, fact806, fact808, fact809, fact810, fact811, fact812, fact813, fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact783) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact798) (dec_true fact800) (dec_false fact802) (dec_false fact804) (dec_false fact806) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact817, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact819, fact821, fact822, fact823, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact833, fact835, fact837, fact839, fact841, fact843, fact844, fact845, fact846, fact847, fact848, fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact819) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact833) (dec_true fact835) (dec_false fact837) (dec_false fact839) (dec_false fact841) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact852, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact853, fact854, fact856, fact858, fact859, fact862, fact863, fact865, fact867, fact869, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact879, fact881, fact883, fact885, fact887, fact888⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact853) (dec_false fact854) (dec_false fact856) (dec_false fact858) (dec_true fact859) (dec_true fact862) (dec_true fact863) (dec_false fact865) (dec_false fact867) (dec_false fact869) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact879) (dec_false fact881) (dec_false fact883) (dec_false fact885) (dec_false fact887) (dec_true fact888)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact889, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact818, fact820, fact855, fact857, fact824, fact861, fact860, fact864, fact866, fact868, fact870, fact832, fact834, fact836, fact838, fact840, fact842, fact878, fact880, fact882, fact884, fact886, fact849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact818) (dec_true fact820) (dec_false fact855) (dec_false fact857) (dec_true fact824) (dec_true fact861) (dec_true fact860) (dec_false fact864) (dec_false fact866) (dec_false fact868) (dec_false fact870) (dec_false fact832) (dec_true fact834) (dec_false fact836) (dec_false fact838) (dec_false fact840) (dec_false fact842) (dec_false fact878) (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_false fact886) (dec_true fact849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact851, realises522⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_true fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact913, realises589⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact924, fact925, fact927, fact934, fact936, fact940, fact942, fact945, fact947, fact953, fact954, fact958, fact959, fact960, fact962, fact964, fact969, fact972, fact974, fact975, fact976, fact977, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact924) (dec_true fact925) (dec_true fact927) (dec_false fact934) (dec_true fact936) (dec_true fact940) (dec_true fact942) (dec_false fact945) (dec_false fact947) (dec_false fact953) (dec_false fact954) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact962) (dec_true fact964) (dec_false fact969) (dec_false fact972) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact981, realises590⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1005, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1029, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_true fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1053, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_true fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1077, realises604⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1078) (dec_true fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082) (dec_true fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1102, realises605⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1126, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1127, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1127) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1151, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1152, fact1153, fact1154, fact1155, fact1156, fact1159, fact1160, fact1161, fact1163, fact1165, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1177, fact1179, fact1181, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_true fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1163) (dec_false fact1165) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1177) (dec_false fact1179) (dec_false fact1181) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1183, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact782, fact785, fact1184, fact1185, fact789, fact1158, fact1157, fact1186, fact1162, fact1164, fact1166, fact797, fact799, fact801, fact803, fact805, fact807, fact1187, fact1188, fact1176, fact1178, fact1180, fact814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact782) (dec_false fact785) (dec_false fact1184) (dec_false fact1185) (dec_true fact789) (dec_true fact1158) (dec_true fact1157) (dec_false fact1186) (dec_false fact1162) (dec_false fact1164) (dec_false fact1166) (dec_false fact797) (dec_true fact799) (dec_false fact801) (dec_false fact803) (dec_false fact805) (dec_false fact807) (dec_false fact1187) (dec_false fact1188) (dec_true fact1176) (dec_false fact1178) (dec_false fact1180) (dec_true fact814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact816, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1189) (dec_true fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1212, realises692⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1213) (dec_true fact1214) (dec_true fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1236, realises712⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1260, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1284, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1308, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared02.fact406, Shared02.fact400, Shared02.fact403, Shared02.fact408, Shared02.fact401, Shared02.fact409, Shared02.fact405, fact519, fact521, fact524, fact523, fact529, Shared02.fact397, fact528, fact533, Shared02.fact396, fact538, Shared02.fact410, fact543, Shared02.fact399, Shared02.fact402, Shared02.fact404, Shared02.fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared02.fact406) (dec_true Shared02.fact400) (dec_false Shared02.fact403) (dec_false Shared02.fact408) (dec_true Shared02.fact401) (dec_true Shared02.fact409) (dec_true Shared02.fact405) (dec_false fact519) (dec_false fact521) (dec_false fact524) (dec_false fact523) (dec_false fact529) (dec_true Shared02.fact397) (dec_false fact528) (dec_false fact533) (dec_true Shared02.fact396) (dec_false fact538) (dec_false Shared02.fact410) (dec_false fact543) (dec_true Shared02.fact399) (dec_false Shared02.fact402) (dec_false Shared02.fact404) (dec_true Shared02.fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared02.fact407, realises724⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact923, fact922, fact926, fact933, fact935, fact939, fact941, fact944, fact946, fact952, fact951, fact957, fact1090, fact956, fact961, fact963, fact968, fact971, fact973, fact948, fact943, fact950, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact923) (dec_true fact922) (dec_true fact926) (dec_false fact933) (dec_true fact935) (dec_true fact939) (dec_true fact941) (dec_false fact944) (dec_false fact946) (dec_false fact952) (dec_false fact951) (dec_false fact957) (dec_true fact1090) (dec_false fact956) (dec_false fact961) (dec_true fact963) (dec_false fact968) (dec_false fact971) (dec_false fact973) (dec_true fact948) (dec_false fact943) (dec_false fact950) (dec_true fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact980, realises725⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1310, fact1312, fact1314, fact1316, fact1318, fact1320, fact1322, fact1324, fact1326, fact1328, fact1329, fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1347, fact1349, fact1351, fact1353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1310) (dec_false fact1312) (dec_false fact1314) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_false fact1322) (dec_false fact1324) (dec_true fact1326) (dec_false fact1328) (dec_false fact1329) (dec_true fact1331) (dec_true fact1333) (dec_true fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_false fact1343) (dec_false fact1345) (dec_false fact1347) (dec_true fact1349) (dec_false fact1351) (dec_true fact1353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1355, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1309, fact1311, fact1313, fact1315, fact1317, fact1319, fact1321, fact1323, fact1325, fact1327, fact1356, fact1330, fact1332, fact1334, fact1336, fact1338, fact1340, fact1342, fact1344, fact1346, fact1348, fact1350, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1309) (dec_false fact1311) (dec_false fact1313) (dec_false fact1315) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_false fact1323) (dec_true fact1325) (dec_false fact1327) (dec_true fact1356) (dec_true fact1330) (dec_true fact1332) (dec_true fact1334) (dec_false fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1342) (dec_false fact1344) (dec_false fact1346) (dec_true fact1348) (dec_false fact1350) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1354, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1357, fact1358, fact1359, fact1360, fact1362, fact1364, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1362) (dec_false fact1364) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_false fact1381) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1384, realises802⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1385, fact1387, fact1389, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1406, fact1408, fact1409, fact1410, fact1411, fact1412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1385) (dec_false fact1387) (dec_false fact1389) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1406) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_true fact1412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1413, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_true fact1436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1437, realises847⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1441, fact1446, fact1452, fact1450, fact1453, fact1457, fact1456, fact1440, fact1458, fact1454, fact1455, fact1460, fact1463, fact1459, fact1464, fact1465, fact1466, fact1471, fact1448, fact1444, fact1447, fact1472, fact1473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1441) (dec_false fact1446) (dec_false fact1452) (dec_false fact1450) (dec_true fact1453) (dec_true fact1457) (dec_true fact1456) (dec_true fact1440) (dec_true fact1458) (dec_true fact1454) (dec_true fact1455) (dec_true fact1460) (dec_false fact1463) (dec_true fact1459) (dec_true fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1471) (dec_false fact1448) (dec_false fact1444) (dec_true fact1447) (dec_false fact1472) (dec_true fact1473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1439, realises862⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact719, fact1386, fact1388, fact1390, fact1361, fact1363, fact1365, fact727, fact729, fact731, fact733, fact735, fact737, fact739, fact741, fact743, fact745, fact1405, fact1407, fact749, fact751, fact753, fact1382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact719) (dec_false fact1386) (dec_false fact1388) (dec_false fact1390) (dec_false fact1361) (dec_false fact1363) (dec_false fact1365) (dec_false fact727) (dec_true fact729) (dec_false fact731) (dec_false fact733) (dec_true fact735) (dec_true fact737) (dec_true fact739) (dec_true fact741) (dec_true fact743) (dec_true fact745) (dec_false fact1405) (dec_false fact1407) (dec_false fact749) (dec_true fact751) (dec_false fact753) (dec_true fact1382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact756, realises879⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1497, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared01.fact498, Shared01.fact501, Shared01.fact474, Shared01.fact473, Shared01.fact484, Shared01.fact502, Shared01.fact497, Shared01.fact456, Shared01.fact494, Shared01.fact463, Shared01.fact472, Shared01.fact479, Shared01.fact476, Shared01.fact490, Shared01.fact477, Shared01.fact475, Shared01.fact492, Shared01.fact503, Shared01.fact486, Shared01.fact482, Shared01.fact489, Shared01.fact495, Shared01.fact469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared01.fact498) (dec_true Shared01.fact501) (dec_true Shared01.fact474) (dec_true Shared01.fact473) (dec_true Shared01.fact484) (dec_true Shared01.fact502) (dec_true Shared01.fact497) (dec_false Shared01.fact456) (dec_false Shared01.fact494) (dec_false Shared01.fact463) (dec_false Shared01.fact472) (dec_true Shared01.fact479) (dec_false Shared01.fact476) (dec_true Shared01.fact490) (dec_false Shared01.fact477) (dec_true Shared01.fact475) (dec_false Shared01.fact492) (dec_false Shared01.fact503) (dec_false Shared01.fact486) (dec_false Shared01.fact482) (dec_true Shared01.fact489) (dec_true Shared01.fact495) (dec_true Shared01.fact469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared01.fact500, realises972⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1521, realises983⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1523, fact1525, fact1526, fact1527, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1543, fact1546, fact1549, fact1551, fact1555, fact1558, fact1559, fact1560, fact1564, fact1565, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false fact1523) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1543) (dec_false fact1546) (dec_true fact1549) (dec_false fact1551) (dec_true fact1555) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1571, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1597, fact1602, fact1603⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_true fact1585) (dec_false fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1597) (dec_true fact1602) (dec_false fact1603)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1604, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1619, fact1620, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1619) (dec_false fact1620) (dec_false fact1623) (dec_true fact1624) (dec_false fact1625) (dec_true fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1638, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1662, realises1132⟩
-- 00000000100000010000100: sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1135 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1135 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  Core.mk_realises 1081600 (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1686, realises1135⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1710, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_false fact1723) (dec_true fact1724) (dec_false fact1725) (dec_true fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1734, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_false fact1749) (dec_true fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1758, realises1147⟩
-- 00000000100000000000100: sum(sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1154 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1154 : Core.studyRow (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  Core.mk_realises 1048832 (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_true fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_true fact1779) (dec_false fact1780) (dec_false fact1781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1782, realises1154⟩
-- 00000000100010000000101: sum(sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1161 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  Core.mk_realises 5247232 (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_true fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_true fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_true fact1803) (dec_false fact1804) (dec_true fact1805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1806, realises1161⟩
-- 00000000100010010000101: sum(sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1165 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1165 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  Core.mk_realises 5280000 (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_true fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_true fact1819) (dec_false fact1820) (dec_false fact1821) (dec_true fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_true fact1827) (dec_false fact1828) (dec_true fact1829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1830, realises1165⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
