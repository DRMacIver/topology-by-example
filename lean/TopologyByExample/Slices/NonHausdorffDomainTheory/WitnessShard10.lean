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
private noncomputable abbrev sp17 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp18 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp19 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := (ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp21 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp23 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp24 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp25 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp30 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp31 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp32 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp33 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp34 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp37 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp38 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp39 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp40 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp42 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp45 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp46 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp47 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp48 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp49 := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp50 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp52 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp53 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp54 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp55 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp56 := (OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp57 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp58 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp60 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp61 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp64 := OnePoint TopologyByExample.SequentialFan
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp66 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp67 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : T1Space (OnePoint ℚ) :=
  propLogic51 _ _ Shared03.fact825 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
private theorem fact2 : TopologyByExample.TDSpace (sp34) :=
  propLogic28 _ _ _ fact1 Shared00.fact895 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T1Space (sp34)) :=
  propLogic22 _ _ _ Shared00.fact898 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic22 _ _ _ Shared00.fact888 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic53 _ _ _ Shared03.fact818 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
private theorem fact6 : ¬(T2Space (sp34)) :=
  propLogic27 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic22 _ _ _ Shared00.fact881 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic22 _ _ _ Shared00.fact901 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic22 _ _ _ Shared00.fact894 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact11 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic27 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic8 _ _ _ fact1 fact11 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic27 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
private theorem fact16 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact17 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic5 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
private theorem fact18 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic27 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic27 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic52 _ _ _ _ _ _ _ _ _ _ Shared03.fact817 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact22 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared03.fact819 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact23 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic18 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact24 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic27 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : CompactSpace (OnePoint ℚ) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
private theorem fact26 : CompactSpace (sp34) :=
  propLogic28 _ _ _ fact25 Shared00.fact871 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic27 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact29 : ¬(PrespectralSpace (sp34)) :=
  propLogic27 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic22 _ _ _ Shared00.fact869 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic31 _ _ Shared03.fact859 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℚ)))
private theorem fact32 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic27 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic50 _ _ _ _ Shared03.fact825 Shared03.fact818 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
private theorem fact34 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
private theorem fact35 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic27 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(Finite (OnePoint ℚ)) :=
  propLogic55 _ _ Shared03.fact857 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
private theorem fact37 : ¬(Finite (sp34)) :=
  propLogic27 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(Countable (sp34)) :=
  propLogic22 _ _ _ Shared00.fact880 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(FirstCountableTopology (sp34)) :=
  propLogic27 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(SecondCountableTopology (sp34)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared03.fact820 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact42 : ¬(BaireSpace (sp34)) :=
  propLogic27 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : T0Space (OnePoint ℚ) :=
  propLogic51 _ _ Shared03.fact834 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
private theorem fact44 : T0Space (sp34) :=
  propLogic28 _ _ _ fact43 Shared00.fact897 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : TopologyByExample.TDSpace (sp32) :=
  propLogic29 _ _ _ fact1 Shared00.fact688 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(T1Space (sp32)) :=
  propLogic23 _ _ _ Shared00.fact690 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic23 _ _ _ Shared00.fact685 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : ¬(T2Space (sp32)) :=
  propLogic19 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact49 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
private theorem fact50 : TopologyByExample.DSpace (sp32) :=
  propLogic29 _ _ _ fact49 Shared00.fact683 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact51 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic23 _ _ _ Shared00.fact692 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact52 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic23 _ _ _ Shared00.fact687 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact53 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic19 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact54 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic19 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact55 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic19 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact56 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic19 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact57 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic19 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact58 : CompactSpace (sp32) :=
  propLogic29 _ _ _ fact25 Shared00.fact678 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact59 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic19 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact60 : ¬(PrespectralSpace (sp32)) :=
  propLogic19 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact61 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic23 _ _ _ Shared00.fact677 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact62 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic19 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic19 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact64 : ¬(Finite (sp32)) :=
  propLogic19 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact65 : ¬(Countable (sp32)) :=
  propLogic23 _ _ _ Shared00.fact682 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact66 : ¬(FirstCountableTopology (sp32)) :=
  propLogic19 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact67 : ¬(SecondCountableTopology (sp32)) :=
  propLogic19 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact68 : ¬(BaireSpace (sp32)) :=
  propLogic19 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact69 : T0Space (sp32) :=
  propLogic29 _ _ _ fact43 Shared00.fact689 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact70 : TopologyByExample.TDSpace (sp35) :=
  propLogic29 _ _ _ fact1 Shared03.fact630 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T1Space (sp35) :=
  propLogic29 _ _ _ fact0 Shared03.fact632 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic23 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact73 : ¬(T2Space (sp35)) :=
  propLogic19 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact74 : TopologyByExample.DSpace (sp35) :=
  propLogic29 _ _ _ fact49 Shared03.fact621 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact75 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic23 _ _ _ Shared03.fact634 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic23 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic19 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic19 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic19 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic19 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic19 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : CompactSpace (sp35) :=
  propLogic29 _ _ _ fact25 Shared03.fact617 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic19 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : ¬(PrespectralSpace (sp35)) :=
  propLogic19 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic23 _ _ _ Shared03.fact615 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic19 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact88 : ¬(Finite (sp35)) :=
  propLogic19 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact89 : ¬(Countable (sp35)) :=
  propLogic23 _ _ _ Shared03.fact620 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact90 : ¬(FirstCountableTopology (sp35)) :=
  propLogic19 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact91 : ¬(SecondCountableTopology (sp35)) :=
  propLogic19 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact92 : ¬(BaireSpace (sp35)) :=
  propLogic19 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : T0Space (sp35) :=
  propLogic29 _ _ _ fact43 Shared03.fact631 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact94 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact95 : ¬(T1Space (sp21)) :=
  propLogic19 _ _ _ Shared02.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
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
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h192 : Nonempty (OnePoint ℚ) := condition96
  have _h194 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic61 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic23 _ _ _ fact98 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact100 : ¬(T2Space (sp53)) :=
  have _h199 : Nonempty (OnePoint ℚ) := condition96
  have _h200 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact101 : ¬(T2Space (sp21)) :=
  propLogic23 _ _ _ fact100 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact102 : TopologyByExample.DSpace (sp53) :=
  propLogic10 _ _ _ fact49 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact103 : TopologyByExample.DSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact710 fact102 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact104 : TopologyByExample.SoberSpace (sp53) :=
  propLogic10 _ _ _ fact21 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact541 fact105 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact107 : TopologyByExample.SoberSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact540 fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h217 : Nonempty (OnePoint ℚ) := condition96
  have _h218 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact109 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic23 _ _ _ fact108 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact110 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h223 : Nonempty (OnePoint ℚ) := condition96
  have _h224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic62 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact111 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic23 _ _ _ fact110 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact112 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h229 : Nonempty (OnePoint ℚ) := condition96
  have _h230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic23 _ _ _ fact112 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h235 : Nonempty (OnePoint ℚ) := condition96
  have _h236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic23 _ _ _ fact114 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  have _h241 : Nonempty (OnePoint ℚ) := condition96
  have _h242 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic21 _ _ _ fact23 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic23 _ _ _ fact116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact118 : CompactSpace (sp53) :=
  propLogic10 _ _ _ fact25 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact119 : CompactSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact546 fact118 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact120 : ¬(LocallyCompactSpace (sp53)) :=
  have _h251 : Nonempty (OnePoint ℚ) := condition96
  have _h252 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic58 _ _ _ fact22 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact121 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic23 _ _ _ fact120 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact122 : ¬(PrespectralSpace (sp53)) :=
  have _h257 : Nonempty (OnePoint ℚ) := condition96
  have _h258 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic21 _ _ _ fact28 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact123 : ¬(PrespectralSpace (sp21)) :=
  propLogic23 _ _ _ fact122 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact124 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h263 : Nonempty (OnePoint ℚ) := condition96
  have _h264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic26 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic23 _ _ _ fact124 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h269 : Nonempty (OnePoint ℚ) := condition96
  have _h270 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact127 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic23 _ _ _ fact126 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact128 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h275 : Nonempty (OnePoint ℚ) := condition96
  have _h276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact129 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic23 _ _ _ fact128 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact130 : ¬(Finite (sp53)) :=
  have _h281 : Nonempty (OnePoint ℚ) := condition96
  have _h282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact131 : ¬(Finite (sp21)) :=
  propLogic23 _ _ _ fact130 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact132 : ¬(Countable (sp53)) :=
  have _h287 : Nonempty (OnePoint ℚ) := condition96
  have _h288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact133 : ¬(Countable (sp21)) :=
  propLogic23 _ _ _ fact132 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact134 : ¬(FirstCountableTopology (sp53)) :=
  have _h293 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact135 : ¬(FirstCountableTopology (sp21)) :=
  propLogic23 _ _ _ fact134 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact136 : ¬(SecondCountableTopology (sp53)) :=
  have _h298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact137 : ¬(SecondCountableTopology (sp21)) :=
  propLogic23 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact138 : ¬(BaireSpace (sp53)) :=
  have _h303 : Nonempty (OnePoint ℚ) := condition96
  have _h304 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic60 _ _ _ _ _ _ _ fact41 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact139 : ¬(BaireSpace (sp21)) :=
  propLogic23 _ _ _ fact138 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact140 : T0Space (sp53) :=
  propLogic10 _ _ _ fact43 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact141 : T0Space (sp21) :=
  propLogic29 _ _ _ Shared03.fact566 fact140 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact142 : TopologyByExample.TDSpace (sp53) :=
  propLogic10 _ _ _ fact1 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact143 : TopologyByExample.TDSpace (sp27) :=
  propLogic7 _ _ fact142 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition144 : Nonempty (sp53) := by
  have h317 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h317
  have h318 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h318
  have h316 : Nonempty (sp53) := inferInstance
  exact h316
private theorem fact145 : ¬(T1Space (sp27)) :=
  have _h319 : Nonempty (sp53) := condition144
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact146 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h322 : Nonempty (sp53) := condition144
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact147 : ¬(T2Space (sp27)) :=
  have _h325 : Nonempty (sp53) := condition144
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact148 : TopologyByExample.DSpace (sp27) :=
  propLogic7 _ _ fact102 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact149 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic7 _ _ fact105 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact150 : TopologyByExample.SoberSpace (sp27) :=
  propLogic7 _ _ fact104 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact151 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic24 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic24 _ _ fact110 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact153 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic24 _ _ fact112 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact154 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic24 _ _ fact114 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact155 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic24 _ _ fact116 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact156 : CompactSpace (sp27) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact157 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic24 _ _ fact120 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact158 : ¬(PrespectralSpace (sp27)) :=
  propLogic24 _ _ fact122 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact159 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic24 _ _ fact124 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact160 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic24 _ _ fact126 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h354 : Nonempty (sp53) := condition144
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact162 : ¬(Finite (sp27)) :=
  propLogic24 _ _ fact130 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact163 : ¬(Countable (sp27)) :=
  propLogic24 _ _ fact132 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact164 : ¬(FirstCountableTopology (sp27)) :=
  propLogic24 _ _ fact134 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact165 : ¬(SecondCountableTopology (sp27)) :=
  propLogic24 _ _ fact136 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact166 : ¬(BaireSpace (sp27)) :=
  propLogic24 _ _ fact138 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact167 : T0Space (sp27) :=
  propLogic7 _ _ fact140 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact168 : T1Space (sp53) :=
  propLogic10 _ _ _ fact0 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : TopologyByExample.TDSpace (sp20) :=
  propLogic29 _ _ _ Shared01.fact383 Shared01.fact709 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact170 : ¬(T1Space (sp20)) :=
  propLogic23 _ _ _ Shared01.fact711 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact171 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact703 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact172 : ¬(T2Space (sp20)) :=
  propLogic23 _ _ _ Shared01.fact712 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact173 : TopologyByExample.DSpace (sp20) :=
  propLogic29 _ _ _ Shared01.fact369 Shared01.fact700 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact174 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact713 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact175 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact708 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact176 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic19 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact177 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact379 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact178 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact348 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact179 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact357 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact180 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic29 _ _ _ Shared01.fact364 Shared01.fact698 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact181 : ¬(CompactSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact182 : LocallyCompactSpace (sp20) :=
  propLogic29 _ _ _ Shared01.fact375 Shared01.fact704 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact183 : ¬(PrespectralSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact362 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact184 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact696 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact185 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact377 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact388 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact187 : ¬(Finite (sp20)) :=
  propLogic19 _ _ _ Shared01.fact371 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact188 : ¬(Countable (sp20)) :=
  propLogic19 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact189 : ¬(FirstCountableTopology (sp20)) :=
  propLogic23 _ _ _ Shared01.fact702 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact190 : ¬(SecondCountableTopology (sp20)) :=
  propLogic23 _ _ _ Shared01.fact707 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact191 : ¬(BaireSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact694 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact192 : T0Space (sp20) :=
  propLogic29 _ _ _ Shared01.fact385 Shared01.fact710 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact193 : TopologyByExample.TDSpace (sp17) :=
  propLogic80 _ _ _ Shared00.fact370 Shared00.fact277 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact194 : TopologyByExample.TDSpace (sp12) :=
  propLogic29 _ _ _ Shared01.fact383 fact193 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact195 : T1Space (sp17) :=
  propLogic80 _ _ _ Shared00.fact364 Shared00.fact244 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact196 : T1Space (sp12) :=
  propLogic29 _ _ _ Shared01.fact386 fact195 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact197 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic21 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact198 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic23 _ _ _ fact197 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact199 : ¬(T2Space (sp17)) :=
  propLogic30 _ _ _ Shared00.fact282 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact200 : ¬(T2Space (sp12)) :=
  propLogic23 _ _ _ fact199 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact201 : TopologyByExample.DSpace (sp17) :=
  propLogic80 _ _ _ Shared00.fact365 Shared00.fact271 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact202 : TopologyByExample.DSpace (sp12) :=
  propLogic29 _ _ _ Shared01.fact369 fact201 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact203 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic80 _ _ _ Shared00.fact373 Shared00.fact269 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact204 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic29 _ _ _ Shared01.fact387 fact203 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact280 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact206 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic23 _ _ _ fact205 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact207 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic19 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact208 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic19 _ _ _ Shared01.fact379 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact209 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic19 _ _ _ Shared01.fact348 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact210 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic19 _ _ _ Shared01.fact357 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact211 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact270 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact212 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic23 _ _ _ fact211 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact213 : ¬(CompactSpace (sp12)) :=
  propLogic19 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact214 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact249 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact215 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic23 _ _ _ fact214 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact216 : ¬(PrespectralSpace (sp12)) :=
  propLogic19 _ _ _ Shared01.fact362 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact217 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic80 _ _ _ Shared00.fact360 Shared00.fact263 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact218 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic29 _ _ _ Shared01.fact360 fact217 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic19 _ _ _ Shared01.fact377 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic19 _ _ _ Shared01.fact388 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact221 : ¬(Finite (sp12)) :=
  propLogic19 _ _ _ Shared01.fact371 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact222 : ¬(Countable (sp12)) :=
  propLogic19 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact223 : ¬(FirstCountableTopology (sp17)) :=
  propLogic30 _ _ _ Shared00.fact275 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact224 : ¬(FirstCountableTopology (sp12)) :=
  propLogic23 _ _ _ fact223 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact225 : ¬(SecondCountableTopology (sp17)) :=
  propLogic30 _ _ _ Shared00.fact279 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact226 : ¬(SecondCountableTopology (sp12)) :=
  propLogic23 _ _ _ fact225 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact227 : ¬(BaireSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact261 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact228 : ¬(BaireSpace (sp12)) :=
  propLogic23 _ _ _ fact227 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact229 : T0Space (sp17) :=
  propLogic80 _ _ _ Shared00.fact371 Shared00.fact281 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact230 : T0Space (sp12) :=
  propLogic29 _ _ _ Shared01.fact385 fact229 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp17)))
private theorem fact231 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact383 fact1 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact232 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact386 fact0 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact233 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact817 Shared03.fact858 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact234 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact359 fact233 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact235 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact236 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact369 fact49 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact237 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic54 _ _ _ _ _ _ _ _ _ _ Shared03.fact817 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact238 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact387 fact237 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact239 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact382 fact21 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact240 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact242 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact243 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact244 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact245 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic27 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact246 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact247 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact248 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic49 _ _ _ _ _ _ _ _ _ _ Shared03.fact817 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact249 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact360 fact248 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact250 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact251 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact252 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact36 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact253 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic27 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact254 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact255 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact256 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact41 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact257 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared01.fact385 fact43 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact258 : TopologyByExample.TDSpace (sp45) :=
  propLogic80 _ _ _ fact1 Shared03.fact522 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact259 : ¬(T1Space (sp45)) :=
  propLogic30 _ _ _ Shared03.fact525 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact260 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic30 _ _ _ Shared03.fact558 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact261 : ¬(T2Space (sp45)) :=
  propLogic30 _ _ _ Shared03.fact569 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact262 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic30 _ _ _ Shared03.fact506 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact263 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic30 _ _ _ Shared03.fact519 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact264 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic30 _ _ _ Shared03.fact520 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact265 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic21 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact266 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic30 _ _ _ Shared03.fact554 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic21 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact268 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic21 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact269 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact270 : CompactSpace (sp45) :=
  propLogic80 _ _ _ fact25 Shared03.fact496 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact271 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact272 : ¬(PrespectralSpace (sp45)) :=
  propLogic21 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact273 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic80 _ _ _ fact248 Shared01.fact148 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact274 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic30 _ _ _ Shared03.fact577 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact276 : ¬(Finite (sp45)) :=
  propLogic30 _ _ _ Shared03.fact555 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact277 : ¬(Countable (sp45)) :=
  propLogic30 _ _ _ Shared03.fact551 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact278 : ¬(FirstCountableTopology (sp45)) :=
  propLogic21 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact279 : ¬(SecondCountableTopology (sp45)) :=
  propLogic30 _ _ _ Shared03.fact516 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact280 : ¬(BaireSpace (sp45)) :=
  propLogic21 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact281 : T0Space (sp45) :=
  propLogic80 _ _ _ fact43 Shared03.fact518 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact282 : TopologyByExample.TDSpace (sp68) :=
  propLogic28 _ _ _ fact1 Shared03.fact464 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact283 : T1Space (sp68) :=
  propLogic28 _ _ _ fact0 Shared03.fact434 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact284 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic22 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact285 : ¬(T2Space (sp68)) :=
  propLogic22 _ _ _ Shared02.fact177 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact286 : TopologyByExample.DSpace (sp68) :=
  propLogic28 _ _ _ fact49 Shared03.fact435 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact287 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic22 _ _ _ Shared03.fact436 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact288 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic22 _ _ _ Shared03.fact437 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact289 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic22 _ _ _ Shared03.fact432 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic22 _ _ _ Shared03.fact465 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact291 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic22 _ _ _ Shared03.fact439 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact292 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic22 _ _ _ Shared03.fact438 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact293 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic27 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact294 : CompactSpace (sp68) :=
  propLogic28 _ _ _ fact25 Shared03.fact616 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact295 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic27 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact296 : ¬(PrespectralSpace (sp68)) :=
  propLogic27 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact297 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic28 _ _ _ fact248 Shared03.fact445 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact298 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic27 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic22 _ _ _ Shared02.fact179 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact300 : ¬(Finite (sp68)) :=
  propLogic22 _ _ _ Shared03.fact458 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact301 : ¬(Countable (sp68)) :=
  propLogic22 _ _ _ Shared03.fact454 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact302 : ¬(FirstCountableTopology (sp68)) :=
  propLogic22 _ _ _ Shared03.fact431 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact303 : ¬(SecondCountableTopology (sp68)) :=
  propLogic22 _ _ _ Shared03.fact457 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact304 : ¬(BaireSpace (sp68)) :=
  propLogic27 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact305 : T0Space (sp68) :=
  propLogic28 _ _ _ fact43 Shared03.fact470 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact306 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic27 _ _ _ Shared03.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact307 : ¬(T1Space (sp59)) :=
  propLogic27 _ _ _ Shared02.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact308 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic27 _ _ _ Shared02.fact728 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact309 : ¬(T2Space (sp59)) :=
  propLogic22 _ _ _ fact5 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact310 : TopologyByExample.DSpace (sp59) :=
  propLogic28 _ _ _ Shared03.fact710 fact49 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact311 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic28 _ _ _ Shared03.fact541 fact237 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact312 : TopologyByExample.SoberSpace (sp59) :=
  propLogic28 _ _ _ Shared03.fact540 fact21 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact313 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic22 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact314 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic22 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact315 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic22 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact316 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic22 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact317 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic22 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact318 : CompactSpace (sp59) :=
  propLogic28 _ _ _ Shared03.fact546 fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact319 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic22 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact320 : ¬(PrespectralSpace (sp59)) :=
  propLogic22 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact321 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic28 _ _ _ Shared02.fact767 fact248 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact322 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic22 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact323 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic22 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact324 : ¬(Finite (sp59)) :=
  propLogic22 _ _ _ fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact325 : ¬(Countable (sp59)) :=
  propLogic27 _ _ _ Shared03.fact671 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact326 : ¬(FirstCountableTopology (sp59)) :=
  propLogic22 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact327 : ¬(SecondCountableTopology (sp59)) :=
  propLogic22 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact328 : ¬(BaireSpace (sp59)) :=
  propLogic22 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact329 : T0Space (sp59) :=
  propLogic28 _ _ _ Shared03.fact566 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact330 : TopologyByExample.TDSpace (sp25) :=
  propLogic28 _ _ _ Shared01.fact383 Shared00.fact398 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact331 : ¬(T1Space (sp25)) :=
  propLogic22 _ _ _ Shared00.fact400 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact333 : ¬(T2Space (sp25)) :=
  propLogic22 _ _ _ Shared00.fact401 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact334 : TopologyByExample.DSpace (sp25) :=
  propLogic28 _ _ _ Shared01.fact369 Shared00.fact388 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact402 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact396 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact337 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic22 _ _ _ Shared00.fact376 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact338 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact394 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact339 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact377 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact340 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact380 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact341 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic28 _ _ _ Shared01.fact364 Shared00.fact385 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact342 : ¬(CompactSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact343 : LocallyCompactSpace (sp25) :=
  propLogic28 _ _ _ Shared01.fact375 Shared00.fact393 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact344 : ¬(PrespectralSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact362 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact345 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic28 _ _ _ Shared01.fact360 Shared00.fact383 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact377 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact403 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact348 : ¬(Finite (sp25)) :=
  propLogic22 _ _ _ Shared00.fact390 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact349 : ¬(Countable (sp25)) :=
  propLogic27 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact350 : ¬(FirstCountableTopology (sp25)) :=
  propLogic22 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact351 : ¬(SecondCountableTopology (sp25)) :=
  propLogic22 _ _ _ Shared00.fact395 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact352 : ¬(BaireSpace (sp25)) :=
  propLogic22 _ _ _ Shared00.fact379 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact353 : T0Space (sp25) :=
  propLogic28 _ _ _ Shared01.fact385 Shared00.fact399 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact354 : TopologyByExample.TDSpace (sp52) :=
  propLogic28 _ _ _ Shared01.fact383 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact355 : T1Space (sp52) :=
  propLogic28 _ _ _ Shared01.fact386 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact357 : ¬(T2Space (sp52)) :=
  propLogic22 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact358 : TopologyByExample.DSpace (sp52) :=
  propLogic28 _ _ _ Shared01.fact369 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact359 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic22 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact365 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic28 _ _ _ Shared01.fact364 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact366 : ¬(CompactSpace (sp52)) :=
  propLogic27 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact367 : LocallyCompactSpace (sp52) :=
  propLogic28 _ _ _ Shared01.fact375 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact368 : ¬(PrespectralSpace (sp52)) :=
  propLogic27 _ _ _ Shared01.fact362 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact369 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic28 _ _ _ Shared01.fact360 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic27 _ _ _ Shared01.fact377 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact372 : ¬(Finite (sp52)) :=
  propLogic22 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact373 : ¬(Countable (sp52)) :=
  propLogic27 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact374 : ¬(FirstCountableTopology (sp52)) :=
  propLogic22 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact375 : ¬(SecondCountableTopology (sp52)) :=
  propLogic22 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact376 : ¬(BaireSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact377 : T0Space (sp52) :=
  propLogic28 _ _ _ Shared01.fact385 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact378 : TopologyByExample.TDSpace (sp26) :=
  propLogic7 _ _ fact354 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition379 : Nonempty ℝ := by
  have h793 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty (ℝ × ℝ) := by
  have h794 : Nonempty ℝ := condition379
  let : Nonempty ℝ := h794
  have h795 : Nonempty ℝ := condition379
  let : Nonempty ℝ := h795
  have h792 : Nonempty (ℝ × ℝ) := inferInstance
  exact h792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition381 : Nonempty (sp52) := by
  have h796 : Nonempty (ℝ × ℝ) := condition380
  let : Nonempty (ℝ × ℝ) := h796
  have h791 : Nonempty (sp52) := inferInstance
  exact h791
private theorem fact382 : ¬(T1Space (sp26)) :=
  have _h797 : Nonempty (sp52) := condition381
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact383 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h800 : Nonempty (sp52) := condition381
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact384 : ¬(T2Space (sp26)) :=
  have _h803 : Nonempty (sp52) := condition381
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact385 : TopologyByExample.DSpace (sp26) :=
  propLogic7 _ _ fact358 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact386 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic24 _ _ fact359 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact387 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic24 _ _ fact360 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact388 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic24 _ _ fact361 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact389 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic24 _ _ fact362 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact390 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic24 _ _ fact363 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact391 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic24 _ _ fact364 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact392 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic7 _ _ fact365 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact393 : CompactSpace (sp26) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact394 : LocallyCompactSpace (sp26) :=
  propLogic7 _ _ fact367 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact395 : ¬(PrespectralSpace (sp26)) :=
  propLogic24 _ _ fact368 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact396 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic7 _ _ fact369 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact397 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic24 _ _ fact370 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h832 : Nonempty (sp52) := condition381
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact399 : ¬(Finite (sp26)) :=
  propLogic24 _ _ fact372 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact400 : ¬(Countable (sp26)) :=
  propLogic24 _ _ fact373 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact401 : ¬(FirstCountableTopology (sp26)) :=
  propLogic24 _ _ fact374 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact402 : ¬(SecondCountableTopology (sp26)) :=
  propLogic24 _ _ fact375 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact403 : ¬(BaireSpace (sp26)) :=
  propLogic24 _ _ fact376 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact404 : T0Space (sp26) :=
  propLogic7 _ _ fact377 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact405 : TopologyByExample.TDSpace (sp28) :=
  propLogic28 _ _ _ fact1 Shared01.fact804 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(T1Space (sp28)) :=
  propLogic22 _ _ _ Shared01.fact806 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic22 _ _ _ Shared01.fact798 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(T2Space (sp28)) :=
  propLogic27 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic22 _ _ _ Shared01.fact795 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic22 _ _ _ Shared01.fact808 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic22 _ _ _ Shared01.fact803 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic27 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic27 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic27 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic27 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic27 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : CompactSpace (sp28) :=
  propLogic28 _ _ _ fact25 Shared01.fact791 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic27 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(PrespectralSpace (sp28)) :=
  propLogic27 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic22 _ _ _ Shared01.fact790 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic27 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic27 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(Finite (sp28)) :=
  propLogic27 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : Countable (sp28) :=
  propLogic28 _ _ _ fact15 Shared01.fact794 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(FirstCountableTopology (sp28)) :=
  propLogic27 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(SecondCountableTopology (sp28)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(BaireSpace (sp28)) :=
  propLogic27 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : T0Space (sp28) :=
  propLogic28 _ _ _ fact43 Shared01.fact805 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : TopologyByExample.TDSpace (sp31) :=
  propLogic29 _ _ _ fact1 Shared00.fact605 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact430 : ¬(T1Space (sp31)) :=
  propLogic23 _ _ _ Shared00.fact608 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic23 _ _ _ Shared00.fact595 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : ¬(T2Space (sp31)) :=
  propLogic19 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact433 : TopologyByExample.DSpace (sp31) :=
  propLogic29 _ _ _ fact49 Shared00.fact587 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic23 _ _ _ Shared00.fact611 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact435 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic23 _ _ _ Shared00.fact603 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact436 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic19 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic19 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic19 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact440 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic19 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact441 : CompactSpace (sp31) :=
  propLogic29 _ _ _ fact25 Shared00.fact583 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact442 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic19 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact443 : ¬(PrespectralSpace (sp31)) :=
  propLogic19 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic23 _ _ _ Shared00.fact581 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic19 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic19 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact447 : ¬(Finite (sp31)) :=
  propLogic19 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact448 : Countable (sp31) :=
  propLogic29 _ _ _ fact15 Shared00.fact585 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact449 : ¬(FirstCountableTopology (sp31)) :=
  propLogic19 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact450 : ¬(SecondCountableTopology (sp31)) :=
  propLogic19 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact451 : ¬(BaireSpace (sp31)) :=
  propLogic19 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact452 : T0Space (sp31) :=
  propLogic29 _ _ _ fact43 Shared00.fact606 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact453 : TopologyByExample.TDSpace (sp18) :=
  propLogic28 _ _ _ fact1 Shared01.fact774 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact454 : T1Space (sp18) :=
  propLogic28 _ _ _ fact0 Shared01.fact777 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic22 _ _ _ Shared01.fact766 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact456 : ¬(T2Space (sp18)) :=
  propLogic27 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact457 : TopologyByExample.DSpace (sp18) :=
  propLogic28 _ _ _ fact49 Shared01.fact763 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact458 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic22 _ _ _ Shared01.fact779 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact459 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic22 _ _ _ Shared01.fact772 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact460 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic27 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic27 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic27 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact463 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic27 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact464 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic27 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact465 : CompactSpace (sp18) :=
  propLogic28 _ _ _ fact25 Shared01.fact751 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact466 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic27 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact467 : ¬(PrespectralSpace (sp18)) :=
  propLogic27 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact468 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic22 _ _ _ Shared01.fact749 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact469 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic27 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact470 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic27 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact471 : ¬(Finite (sp18)) :=
  propLogic27 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact472 : Countable (sp18) :=
  propLogic28 _ _ _ fact15 Shared01.fact760 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact473 : ¬(FirstCountableTopology (sp18)) :=
  propLogic27 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact474 : ¬(SecondCountableTopology (sp18)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact475 : ¬(BaireSpace (sp18)) :=
  propLogic27 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact476 : T0Space (sp18) :=
  propLogic28 _ _ _ fact43 Shared01.fact776 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact477 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact94 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact478 : ¬(T1Space (sp19)) :=
  propLogic19 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact479 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact480 : ¬(T2Space (sp19)) :=
  propLogic19 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact481 : TopologyByExample.DSpace (sp48) :=
  propLogic10 _ _ _ fact49 Shared03.fact981 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact482 : TopologyByExample.DSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact417 fact481 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact483 : TopologyByExample.SoberSpace (sp48) :=
  propLogic10 _ _ _ fact21 Shared03.fact982 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact484 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic3 _ _ fact483 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact485 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact419 fact484 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact486 : TopologyByExample.SoberSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact418 fact483 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact487 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition488 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1015 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1015
private theorem fact489 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h1014 : Nonempty (OnePoint ℚ) := condition96
  have _h1016 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic33 _ _ _ _ _ fact13 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact490 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic23 _ _ _ fact489 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact491 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h1021 : Nonempty (OnePoint ℚ) := condition96
  have _h1022 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact18 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact492 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic23 _ _ _ fact491 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact493 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h1027 : Nonempty (OnePoint ℚ) := condition96
  have _h1028 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact17 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic23 _ _ _ fact493 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact495 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  have _h1033 : Nonempty (OnePoint ℚ) := condition96
  have _h1034 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact23 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact496 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic23 _ _ _ fact495 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact497 : CompactSpace (sp48) :=
  propLogic10 _ _ _ fact25 Shared02.fact342 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact498 : CompactSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact421 fact497 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact499 : ¬(LocallyCompactSpace (sp48)) :=
  have _h1043 : Nonempty (OnePoint ℚ) := condition96
  have _h1044 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic58 _ _ _ fact22 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact500 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic23 _ _ _ fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact501 : ¬(PrespectralSpace (sp48)) :=
  have _h1049 : Nonempty (OnePoint ℚ) := condition96
  have _h1050 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact28 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact502 : ¬(PrespectralSpace (sp19)) :=
  propLogic23 _ _ _ fact501 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact503 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h1055 : Nonempty (OnePoint ℚ) := condition96
  have _h1056 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic26 _ _ _ _ _ Shared03.fact988 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact504 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic23 _ _ _ fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact505 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h1061 : Nonempty (OnePoint ℚ) := condition96
  have _h1062 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact351 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic23 _ _ _ fact505 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact507 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact430 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact508 : ¬(Finite (sp19)) :=
  propLogic19 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact509 : Countable (sp48) :=
  propLogic10 _ _ _ fact15 Shared03.fact1003 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact510 : Countable (sp19) :=
  propLogic29 _ _ _ Shared03.fact138 fact509 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact511 : ¬(FirstCountableTopology (sp48)) :=
  have _h1075 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic31 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact512 : ¬(FirstCountableTopology (sp19)) :=
  propLogic23 _ _ _ fact511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact513 : ¬(SecondCountableTopology (sp48)) :=
  have _h1080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic31 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact514 : ¬(SecondCountableTopology (sp19)) :=
  propLogic23 _ _ _ fact513 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact515 : ¬(BaireSpace (sp48)) :=
  have _h1085 : Nonempty (OnePoint ℚ) := condition96
  have _h1086 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic60 _ _ _ _ _ _ _ fact41 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact516 : ¬(BaireSpace (sp19)) :=
  propLogic23 _ _ _ fact515 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact517 : T0Space (sp48) :=
  propLogic10 _ _ _ fact43 Shared03.fact1027 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact518 : T0Space (sp19) :=
  propLogic29 _ _ _ Shared03.fact93 fact517 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact519 : TopologyByExample.TDSpace (sp48) :=
  propLogic10 _ _ _ fact1 Shared02.fact355 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact520 : ¬(T1Space (sp48)) :=
  have _h1096 : Nonempty (OnePoint ℚ) := condition96
  have _h1097 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact356 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1100 : Nonempty (OnePoint ℚ) := condition96
  have _h1101 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic61 _ _ _ Shared02.fact350 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact522 : ¬(T2Space (sp48)) :=
  have _h1104 : Nonempty (OnePoint ℚ) := condition96
  have _h1105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact357 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h1108 : Nonempty (OnePoint ℚ) := condition96
  have _h1109 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact11 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact524 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1112 : Nonempty (OnePoint ℚ) := condition96
  have _h1113 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact360 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact525 : ¬(Finite (sp48)) :=
  have _h1116 : Nonempty (OnePoint ℚ) := condition96
  have _h1117 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact348 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact526 : TopologyByExample.TDSpace (sp56) :=
  propLogic80 _ _ _ fact1 Shared03.fact776 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact527 : T1Space (sp56) :=
  propLogic80 _ _ _ fact0 Shared03.fact775 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact828 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact529 : ¬(T2Space (sp56)) :=
  propLogic21 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact530 : TopologyByExample.DSpace (sp56) :=
  propLogic80 _ _ _ fact49 Shared03.fact797 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact531 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic80 _ _ _ fact237 Shared02.fact1120 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact532 : TopologyByExample.SoberSpace (sp56) :=
  propLogic80 _ _ _ fact21 Shared03.fact805 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact533 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic21 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic21 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact535 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic21 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact536 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic21 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact538 : CompactSpace (sp56) :=
  propLogic80 _ _ _ fact25 Shared02.fact1105 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact539 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact540 : ¬(PrespectralSpace (sp56)) :=
  propLogic21 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact541 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact787 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic21 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact544 : ¬(Finite (sp56)) :=
  propLogic21 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact545 : Countable (sp56) :=
  propLogic80 _ _ _ fact15 Shared03.fact795 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact546 : ¬(FirstCountableTopology (sp56)) :=
  propLogic21 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact547 : ¬(SecondCountableTopology (sp56)) :=
  propLogic21 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact548 : ¬(BaireSpace (sp56)) :=
  propLogic21 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact549 : T0Space (sp56) :=
  propLogic80 _ _ _ fact43 Shared03.fact808 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact550 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ _ Shared00.fact247 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact551 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact278 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact552 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact251 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact553 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact250 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact554 : ¬(CompactSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact257 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact555 : ¬(PrespectralSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact264 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact276 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic30 _ _ _ Shared00.fact284 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact558 : ¬(Finite (sp17)) :=
  propLogic30 _ _ _ Shared00.fact272 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact559 : Countable (sp17) :=
  propLogic80 _ _ _ Shared00.fact363 Shared00.fact253 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact560 : TopologyByExample.TDSpace (sp61) :=
  propLogic28 _ _ _ Shared03.fact832 Shared00.fact370 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp66)))
private theorem fact561 : T1Space (sp61) :=
  propLogic28 _ _ _ Shared03.fact825 Shared00.fact364 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp66)))
private theorem fact562 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic22 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact563 : ¬(T2Space (sp61)) :=
  propLogic22 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp66)))
private theorem fact564 : TopologyByExample.DSpace (sp61) :=
  propLogic28 _ _ _ Shared03.fact826 Shared00.fact365 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact565 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic28 _ _ _ Shared03.fact862 Shared00.fact373 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp66)))
private theorem fact566 : TopologyByExample.SoberSpace (sp61) :=
  propLogic28 _ _ _ Shared03.fact830 Shared00.fact369 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp66)))
private theorem fact567 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic1 _ _ Shared00.fact366 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp66)))
private theorem fact568 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic22 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp66)))
private theorem fact569 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic8 _ _ _ Shared00.fact370 fact567 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp66)))
private theorem fact570 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic22 _ _ _ fact569 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp66)))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic5 _ _ _ Shared00.fact363 Shared00.fact368 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp66)))
private theorem fact572 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp66)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic22 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic22 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact575 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ Shared00.fact13 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact576 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ fact575 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact577 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic18 _ _ _ Shared00.fact369 fact576 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp66)))
private theorem fact578 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic22 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact579 : ¬(CompactSpace (sp61)) :=
  propLogic27 _ _ _ Shared03.fact848 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact580 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic22 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact581 : ¬(PrespectralSpace (sp66)) :=
  propLogic1 _ _ fact576 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp66)))
private theorem fact582 : ¬(PrespectralSpace (sp61)) :=
  propLogic22 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp66)))
private theorem fact583 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic28 _ _ _ Shared03.fact847 Shared00.fact360 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp66)))
private theorem fact584 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ Shared00.fact13 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact585 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact584 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact586 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic31 _ _ fact585 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact587 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic22 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp66)))
private theorem fact588 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic22 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp66)))
private theorem fact589 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic13 _ _ _ Shared00.fact12 Shared00.fact5 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact590 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact589 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact591 : ¬(Finite (sp66)) :=
  propLogic55 _ _ fact590 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact592 : ¬(Finite (sp61)) :=
  propLogic22 _ _ _ fact591 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp66)))
private theorem fact593 : Countable (sp61) :=
  propLogic28 _ _ _ Shared03.fact814 Shared00.fact363 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact594 : ¬(FirstCountableTopology (sp61)) :=
  propLogic22 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact595 : ¬(SecondCountableTopology (sp61)) :=
  propLogic22 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact596 : ¬(BaireSpace (sp61)) :=
  propLogic27 _ _ _ Shared03.fact820 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp66)))
private theorem fact597 : T0Space (sp61) :=
  propLogic28 _ _ _ Shared03.fact834 Shared00.fact371 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp66)))
private theorem fact598 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact832 fact1 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact599 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact825 fact0 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact600 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact846 fact233 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact601 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact602 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact826 fact49 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact603 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact862 fact237 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact604 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact830 fact21 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact605 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact606 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact607 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact608 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact609 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact610 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic27 _ _ _ Shared03.fact848 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact611 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact612 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact613 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact847 fact248 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact614 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact615 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact616 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact36 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact617 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact814 fact15 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact618 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact619 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact620 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic22 _ _ _ fact41 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact621 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact834 fact43 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact622 : TopologyByExample.TDSpace (sp58) :=
  propLogic80 _ _ _ fact1 Shared03.fact482 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact623 : ¬(T1Space (sp58)) :=
  propLogic30 _ _ _ Shared03.fact484 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact624 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact677 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact625 : ¬(T2Space (sp58)) :=
  propLogic30 _ _ _ Shared03.fact690 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact626 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact145 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact627 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact684 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact685 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact629 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic21 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic21 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact631 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic21 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic21 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact634 : CompactSpace (sp58) :=
  propLogic80 _ _ _ fact25 Shared03.fact478 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact635 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact636 : ¬(PrespectralSpace (sp58)) :=
  propLogic21 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact637 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic80 _ _ _ fact248 Shared03.fact903 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact638 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact694 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact640 : ¬(Finite (sp58)) :=
  propLogic30 _ _ _ Shared03.fact674 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact641 : Countable (sp58) :=
  propLogic80 _ _ _ fact15 Shared03.fact140 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact642 : ¬(FirstCountableTopology (sp58)) :=
  propLogic21 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact643 : ¬(SecondCountableTopology (sp58)) :=
  propLogic21 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact644 : ¬(BaireSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact662 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact645 : T0Space (sp58) :=
  propLogic80 _ _ _ fact43 Shared03.fact184 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact646 : TopologyByExample.TDSpace (sp67) :=
  propLogic28 _ _ _ fact1 Shared02.fact415 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact647 : TopologyByExample.TDSpace (sp44) :=
  propLogic7 _ _ fact646 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition648 : Nonempty (sp67) := by
  have h1365 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h1365
  have h1364 : Nonempty (sp67) := inferInstance
  exact h1364
private theorem fact649 : ¬(T1Space (sp44)) :=
  have _h1366 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact650 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1369 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact651 : ¬(T2Space (sp44)) :=
  have _h1372 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact652 : TopologyByExample.DSpace (sp67) :=
  propLogic28 _ _ _ fact49 Shared02.fact388 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact653 : TopologyByExample.DSpace (sp44) :=
  propLogic7 _ _ fact652 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact411 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic24 _ _ fact654 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact412 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic24 _ _ fact656 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact658 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic22 _ _ _ Shared02.fact537 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact659 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic24 _ _ fact658 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact660 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact576 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic24 _ _ fact660 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact541 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic24 _ _ fact662 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact664 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact540 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact665 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic24 _ _ fact664 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact666 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic27 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic24 _ _ fact666 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact668 : CompactSpace (sp44) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact669 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic27 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact670 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic24 _ _ fact669 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact671 : ¬(PrespectralSpace (sp67)) :=
  propLogic27 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : ¬(PrespectralSpace (sp44)) :=
  propLogic24 _ _ fact671 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact673 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic28 _ _ _ fact248 Shared01.fact189 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic7 _ _ fact673 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact675 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic27 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic24 _ _ fact675 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact677 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1425 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact678 : ¬(Finite (sp67)) :=
  propLogic22 _ _ _ Shared02.fact569 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact679 : ¬(Finite (sp44)) :=
  propLogic24 _ _ fact678 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact680 : Countable (sp67) :=
  propLogic28 _ _ _ fact15 Shared02.fact373 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact681 : Countable (sp44) :=
  propLogic7 _ _ fact680 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact682 : ¬(FirstCountableTopology (sp67)) :=
  propLogic27 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact683 : ¬(FirstCountableTopology (sp44)) :=
  propLogic24 _ _ fact682 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact684 : ¬(SecondCountableTopology (sp67)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact685 : ¬(SecondCountableTopology (sp44)) :=
  propLogic24 _ _ fact684 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact686 : ¬(BaireSpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact377 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact687 : ¬(BaireSpace (sp44)) :=
  propLogic24 _ _ fact686 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact688 : T0Space (sp67) :=
  propLogic28 _ _ _ fact43 Shared02.fact419 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact689 : T0Space (sp44) :=
  propLogic7 _ _ fact688 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact690 : T1Space (sp67) :=
  propLogic28 _ _ _ fact0 Shared02.fact374 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact691 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact573 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : ¬(T2Space (sp67)) :=
  propLogic22 _ _ _ Shared02.fact586 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact693 : CompactSpace (sp67) :=
  propLogic28 _ _ _ fact25 Shared02.fact549 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact694 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic22 _ _ _ Shared02.fact590 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact695 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic27 _ _ _ Shared03.fact94 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact696 : ¬(T1Space (sp57)) :=
  propLogic27 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic27 _ _ _ Shared03.fact425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact698 : ¬(T2Space (sp57)) :=
  propLogic27 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact699 : TopologyByExample.DSpace (sp57) :=
  propLogic28 _ _ _ Shared03.fact417 fact49 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact700 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic28 _ _ _ Shared03.fact419 fact237 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact701 : TopologyByExample.SoberSpace (sp57) :=
  propLogic28 _ _ _ Shared03.fact418 fact21 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact702 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic27 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic22 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic22 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic22 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact706 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic22 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact707 : CompactSpace (sp57) :=
  propLogic28 _ _ _ Shared03.fact421 fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact708 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic22 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact709 : ¬(PrespectralSpace (sp57)) :=
  propLogic22 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact710 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic28 _ _ _ Shared03.fact110 fact248 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic22 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic27 _ _ _ Shared03.fact430 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact713 : ¬(Finite (sp57)) :=
  propLogic27 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact714 : Countable (sp57) :=
  propLogic28 _ _ _ Shared03.fact138 fact15 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact715 : ¬(FirstCountableTopology (sp57)) :=
  propLogic22 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact716 : ¬(SecondCountableTopology (sp57)) :=
  propLogic22 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact717 : ¬(BaireSpace (sp57)) :=
  propLogic22 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact718 : T0Space (sp57) :=
  propLogic28 _ _ _ Shared03.fact93 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact719 : TopologyByExample.TDSpace (sp62) :=
  propLogic7 _ _ fact1 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact720 : ¬(T1Space (sp62)) :=
  have _h1512 : Nonempty (OnePoint ℚ) := condition96
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact721 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1515 : Nonempty (OnePoint ℚ) := condition96
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact722 : ¬(T2Space (sp62)) :=
  have _h1518 : Nonempty (OnePoint ℚ) := condition96
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact723 : TopologyByExample.DSpace (sp62) :=
  propLogic7 _ _ fact49 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact724 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic7 _ _ fact237 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact725 : TopologyByExample.SoberSpace (sp62) :=
  propLogic7 _ _ fact21 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact726 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic24 _ _ fact11 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact727 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic24 _ _ fact13 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact728 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic24 _ _ fact18 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact729 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic24 _ _ fact17 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact730 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic24 _ _ fact23 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact731 : CompactSpace (sp62) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact732 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic24 _ _ fact22 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact733 : ¬(PrespectralSpace (sp62)) :=
  propLogic24 _ _ fact28 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact734 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic7 _ _ fact248 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact735 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic24 _ _ fact31 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact736 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1547 : Nonempty (OnePoint ℚ) := condition96
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact737 : ¬(Finite (sp62)) :=
  propLogic24 _ _ fact36 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact738 : Countable (sp62) :=
  propLogic7 _ _ fact15 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact739 : ¬(FirstCountableTopology (sp62)) :=
  propLogic24 _ _ fact10 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact740 : ¬(SecondCountableTopology (sp62)) :=
  propLogic24 _ _ fact16 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact741 : ¬(BaireSpace (sp62)) :=
  propLogic24 _ _ fact41 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact742 : T0Space (sp62) :=
  propLogic7 _ _ fact43 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact743 : TopologyByExample.TDSpace (sp54) :=
  propLogic28 _ _ _ fact1 Shared00.fact370 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact744 : T1Space (sp54) :=
  propLogic28 _ _ _ fact0 Shared00.fact364 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact745 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic22 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact746 : ¬(T2Space (sp54)) :=
  propLogic22 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact747 : TopologyByExample.DSpace (sp54) :=
  propLogic28 _ _ _ fact49 Shared00.fact365 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact748 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic28 _ _ _ fact237 Shared00.fact373 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact749 : TopologyByExample.SoberSpace (sp54) :=
  propLogic28 _ _ _ fact21 Shared00.fact369 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact750 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic22 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact751 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic22 _ _ _ fact569 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact752 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic22 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact753 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic22 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact754 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic22 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact755 : CompactSpace (sp54) :=
  propLogic28 _ _ _ fact25 Shared00.fact361 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact756 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic22 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact757 : ¬(PrespectralSpace (sp54)) :=
  propLogic22 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact758 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic28 _ _ _ fact248 Shared00.fact360 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic22 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact760 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic22 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact761 : ¬(Finite (sp54)) :=
  propLogic22 _ _ _ fact591 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact762 : Countable (sp54) :=
  propLogic28 _ _ _ fact15 Shared00.fact363 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact763 : ¬(FirstCountableTopology (sp54)) :=
  propLogic22 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact764 : ¬(SecondCountableTopology (sp54)) :=
  propLogic22 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact765 : ¬(BaireSpace (sp54)) :=
  propLogic27 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact766 : T0Space (sp54) :=
  propLogic28 _ _ _ fact43 Shared00.fact371 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact767 : TopologyByExample.TDSpace (sp40) :=
  propLogic29 _ _ _ Shared01.fact383 Shared02.fact417 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : T1Space (sp40) :=
  propLogic29 _ _ _ Shared01.fact386 Shared00.fact566 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic23 _ _ _ Shared00.fact550 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(T2Space (sp40)) :=
  propLogic23 _ _ _ Shared00.fact568 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : TopologyByExample.DSpace (sp40) :=
  propLogic29 _ _ _ Shared01.fact369 Shared02.fact390 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic23 _ _ _ Shared02.fact425 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic23 _ _ _ Shared02.fact413 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic19 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic19 _ _ _ Shared01.fact379 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact776 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic19 _ _ _ Shared01.fact348 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic19 _ _ _ Shared01.fact357 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic29 _ _ _ Shared01.fact364 Shared00.fact536 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : ¬(CompactSpace (sp40)) :=
  propLogic19 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact780 : LocallyCompactSpace (sp40) :=
  propLogic29 _ _ _ Shared01.fact375 Shared00.fact551 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact781 : ¬(PrespectralSpace (sp40)) :=
  propLogic19 _ _ _ Shared01.fact362 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic23 _ _ _ Shared02.fact383 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact783 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic19 _ _ _ Shared01.fact377 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact784 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic19 _ _ _ Shared01.fact388 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact785 : ¬(Finite (sp40)) :=
  propLogic19 _ _ _ Shared01.fact371 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact786 : ¬(Countable (sp40)) :=
  propLogic19 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact787 : FirstCountableTopology (sp40) :=
  propLogic29 _ _ _ Shared01.fact374 Shared02.fact399 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact788 : SecondCountableTopology (sp40) :=
  propLogic29 _ _ _ Shared01.fact380 Shared02.fact409 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact789 : ¬(BaireSpace (sp40)) :=
  propLogic23 _ _ _ Shared02.fact378 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact790 : T0Space (sp40) :=
  propLogic29 _ _ _ Shared01.fact385 Shared02.fact421 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact791 : TopologyByExample.TDSpace (sp5) :=
  propLogic28 _ _ _ Shared00.fact370 Shared03.fact523 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact792 : ¬(T1Space (sp5)) :=
  propLogic22 _ _ _ Shared03.fact526 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact793 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic27 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact794 : ¬(T2Space (sp5)) :=
  propLogic27 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact795 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact507 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact796 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact528 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact797 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact521 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact798 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic27 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact799 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic27 _ _ _ fact569 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact800 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic27 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact801 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic27 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact802 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic27 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact803 : CompactSpace (sp5) :=
  propLogic28 _ _ _ Shared00.fact361 Shared03.fact497 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact804 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic27 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact805 : ¬(PrespectralSpace (sp5)) :=
  propLogic27 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact806 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact495 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact807 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic27 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact808 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic27 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact809 : ¬(Finite (sp5)) :=
  propLogic27 _ _ _ fact591 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact810 : ¬(Countable (sp5)) :=
  propLogic22 _ _ _ Shared03.fact505 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact811 : ¬(FirstCountableTopology (sp5)) :=
  propLogic27 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact812 : ¬(SecondCountableTopology (sp5)) :=
  propLogic27 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact813 : BaireSpace (sp5) :=
  propLogic28 _ _ _ Shared00.fact359 Shared03.fact493 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact814 : T0Space (sp5) :=
  propLogic28 _ _ _ Shared00.fact371 Shared03.fact524 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact815 : TopologyByExample.TDSpace (sp29) :=
  propLogic10 _ _ _ Shared00.fact370 Shared02.fact355 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact816 : TopologyByExample.TDSpace (sp13) :=
  propLogic28 _ _ _ Shared03.fact464 fact815 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition817 : Nonempty (sp66) := by
  have h1711 : Nonempty (sp66) := inferInstance
  exact h1711
private theorem fact818 : ¬(T1Space (sp29)) :=
  have _h1712 : Nonempty (sp66) := condition817
  have _h1713 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact356 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact819 : ¬(T1Space (sp13)) :=
  propLogic22 _ _ _ fact818 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact820 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic27 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact821 : ¬(T2Space (sp13)) :=
  propLogic27 _ _ _ Shared02.fact177 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact822 : TopologyByExample.DSpace (sp29) :=
  propLogic10 _ _ _ Shared00.fact365 Shared03.fact981 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact823 : TopologyByExample.DSpace (sp13) :=
  propLogic28 _ _ _ Shared03.fact435 fact822 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact824 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact436 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact437 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic27 _ _ _ Shared03.fact432 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact465 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact439 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact438 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact830 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  have _h1738 : Nonempty (sp66) := condition817
  have _h1739 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact577 («conditional_rule.product-core-compact» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact831 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic22 _ _ _ fact830 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact832 : CompactSpace (sp29) :=
  propLogic10 _ _ _ Shared00.fact361 Shared02.fact342 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact833 : CompactSpace (sp13) :=
  propLogic28 _ _ _ Shared03.fact616 fact832 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact834 : ¬(LocallyCompactSpace (sp29)) :=
  have _h1748 : Nonempty (sp66) := condition817
  have _h1749 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic58 _ _ _ fact576 («conditional_rule.product-locally-compact-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact835 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic22 _ _ _ fact834 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact836 : ¬(PrespectralSpace (sp29)) :=
  have _h1754 : Nonempty (sp66) := condition817
  have _h1755 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact581 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact837 : ¬(PrespectralSpace (sp13)) :=
  propLogic22 _ _ _ fact836 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact838 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  have _h1760 : Nonempty (sp66) := condition817
  have _h1761 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic26 _ _ _ _ _ Shared03.fact988 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact839 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic22 _ _ _ fact838 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact840 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  have _h1766 : Nonempty (sp66) := condition817
  have _h1767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact351 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic22 _ _ _ fact840 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact842 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic27 _ _ _ Shared02.fact179 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact843 : ¬(Finite (sp13)) :=
  propLogic27 _ _ _ Shared03.fact458 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact844 : ¬(Countable (sp13)) :=
  propLogic27 _ _ _ Shared03.fact454 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact845 : ¬(FirstCountableTopology (sp13)) :=
  propLogic27 _ _ _ Shared03.fact431 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact846 : ¬(SecondCountableTopology (sp13)) :=
  propLogic27 _ _ _ Shared03.fact457 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact847 : BaireSpace (sp29) :=
  have _h1782 : Nonempty (sp66) := condition817
  have _h1783 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic57 _ _ _ _ _ _ _ Shared00.fact359 Shared03.fact978 Shared03.fact983 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact848 : BaireSpace (sp13) :=
  propLogic28 _ _ _ Shared03.fact441 fact847 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact849 : T0Space (sp29) :=
  propLogic10 _ _ _ Shared00.fact371 Shared03.fact1027 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact850 : T0Space (sp13) :=
  propLogic28 _ _ _ Shared03.fact470 fact849 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact851 : TopologyByExample.TDSpace (sp33) :=
  propLogic10 _ _ _ Shared00.fact370 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact852 : TopologyByExample.TDSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact464 fact851 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact853 : T1Space (sp33) :=
  propLogic10 _ _ _ Shared00.fact364 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact854 : T1Space (sp16) :=
  propLogic28 _ _ _ Shared03.fact434 fact853 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic27 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact856 : ¬(T2Space (sp16)) :=
  propLogic27 _ _ _ Shared02.fact177 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact857 : TopologyByExample.DSpace (sp33) :=
  propLogic10 _ _ _ Shared00.fact365 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact858 : TopologyByExample.DSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact435 fact857 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact859 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact436 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact860 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact437 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic27 _ _ _ Shared03.fact432 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact465 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact439 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact438 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact865 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  have _h1820 : Nonempty (sp66) := condition817
  have _h1821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic21 _ _ _ fact577 («conditional_rule.product-core-compact» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact866 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic22 _ _ _ fact865 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact867 : CompactSpace (sp33) :=
  propLogic10 _ _ _ Shared00.fact361 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact868 : CompactSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact616 fact867 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact869 : ¬(LocallyCompactSpace (sp33)) :=
  have _h1830 : Nonempty (sp66) := condition817
  have _h1831 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic58 _ _ _ fact576 («conditional_rule.product-locally-compact-factors» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact870 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic22 _ _ _ fact869 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact871 : ¬(PrespectralSpace (sp33)) :=
  have _h1836 : Nonempty (sp66) := condition817
  have _h1837 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic21 _ _ _ fact581 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact872 : ¬(PrespectralSpace (sp16)) :=
  propLogic22 _ _ _ fact871 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact873 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  have _h1842 : Nonempty (sp66) := condition817
  have _h1843 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic26 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact874 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic22 _ _ _ fact873 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact875 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  have _h1848 : Nonempty (sp66) := condition817
  have _h1849 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic22 _ _ _ fact875 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic27 _ _ _ Shared02.fact179 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact878 : ¬(Finite (sp16)) :=
  propLogic27 _ _ _ Shared03.fact458 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact879 : ¬(Countable (sp16)) :=
  propLogic27 _ _ _ Shared03.fact454 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact880 : ¬(FirstCountableTopology (sp16)) :=
  propLogic27 _ _ _ Shared03.fact431 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact881 : ¬(SecondCountableTopology (sp16)) :=
  propLogic27 _ _ _ Shared03.fact457 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact882 : BaireSpace (sp33) :=
  have _h1864 : Nonempty (sp66) := condition817
  have _h1865 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic57 _ _ _ _ _ _ _ Shared00.fact359 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact883 : BaireSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact441 fact882 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact884 : T0Space (sp33) :=
  propLogic10 _ _ _ Shared00.fact371 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact885 : T0Space (sp16) :=
  propLogic28 _ _ _ Shared03.fact470 fact884 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact886 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact887 : ¬(T1Space (sp11)) :=
  propLogic19 _ _ _ Shared02.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1878 : Nonempty (sp66) := condition817
  have _h1879 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic61 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact889 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic23 _ _ _ fact888 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact890 : ¬(T2Space (sp33)) :=
  have _h1884 : Nonempty (sp66) := condition817
  have _h1885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact891 : ¬(T2Space (sp11)) :=
  propLogic23 _ _ _ fact890 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact892 : TopologyByExample.DSpace (sp11) :=
  propLogic29 _ _ _ Shared03.fact710 fact857 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact893 : TopologyByExample.SoberSpace (sp33) :=
  propLogic10 _ _ _ Shared00.fact369 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact894 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp33)))
private theorem fact895 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic29 _ _ _ Shared03.fact541 fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact896 : TopologyByExample.SoberSpace (sp11) :=
  propLogic29 _ _ _ Shared03.fact540 fact893 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact897 : ¬(AlexandrovDiscrete (sp33)) :=
  have _h1900 : Nonempty (sp66) := condition817
  have _h1901 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact898 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic23 _ _ _ fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact899 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  have _h1906 : Nonempty (sp66) := condition817
  have _h1907 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic62 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact900 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic23 _ _ _ fact899 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact901 : ¬(TopologyByExample.BSpace (sp33)) :=
  have _h1912 : Nonempty (sp66) := condition817
  have _h1913 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic23 _ _ _ fact901 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact903 : ¬(TopologyByExample.CSpace (sp33)) :=
  have _h1918 : Nonempty (sp66) := condition817
  have _h1919 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic23 _ _ _ fact903 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact905 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic23 _ _ _ fact865 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact906 : CompactSpace (sp11) :=
  propLogic29 _ _ _ Shared03.fact546 fact867 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact907 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic23 _ _ _ fact869 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact908 : ¬(PrespectralSpace (sp11)) :=
  propLogic23 _ _ _ fact871 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact909 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic23 _ _ _ fact873 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic23 _ _ _ fact875 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1936 : Nonempty (sp66) := condition817
  have _h1937 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic23 _ _ _ fact911 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact913 : ¬(Finite (sp33)) :=
  have _h1942 : Nonempty (sp66) := condition817
  have _h1943 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact914 : ¬(Finite (sp11)) :=
  propLogic23 _ _ _ fact913 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact915 : ¬(Countable (sp33)) :=
  have _h1948 : Nonempty (sp66) := condition817
  have _h1949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact916 : ¬(Countable (sp11)) :=
  propLogic23 _ _ _ fact915 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact917 : ¬(FirstCountableTopology (sp33)) :=
  have _h1954 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ Shared00.fact366 («conditional_rule.product-first-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact918 : ¬(FirstCountableTopology (sp11)) :=
  propLogic23 _ _ _ fact917 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact919 : ¬(SecondCountableTopology (sp33)) :=
  have _h1959 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ Shared00.fact368 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact920 : ¬(SecondCountableTopology (sp11)) :=
  propLogic23 _ _ _ fact919 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact921 : BaireSpace (sp11) :=
  propLogic29 _ _ _ Shared02.fact766 fact882 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact922 : T0Space (sp11) :=
  propLogic29 _ _ _ Shared03.fact566 fact884 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp33)))
private theorem fact923 : TopologyByExample.TDSpace (sp60) :=
  propLogic28 _ _ _ Shared01.fact383 Shared00.fact370 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact924 : T1Space (sp60) :=
  propLogic28 _ _ _ Shared01.fact386 Shared00.fact364 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact925 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic22 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact926 : ¬(T2Space (sp60)) :=
  propLogic22 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact927 : TopologyByExample.DSpace (sp60) :=
  propLogic28 _ _ _ Shared01.fact369 Shared00.fact365 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact928 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic28 _ _ _ Shared01.fact387 Shared00.fact373 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact929 : TopologyByExample.SoberSpace (sp60) :=
  propLogic28 _ _ _ Shared01.fact382 Shared00.fact369 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic22 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact931 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic22 _ _ _ fact569 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact932 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic22 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact933 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic22 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact934 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic22 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact935 : ¬(CompactSpace (sp60)) :=
  propLogic27 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact936 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic22 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact937 : ¬(PrespectralSpace (sp60)) :=
  propLogic22 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact938 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic28 _ _ _ Shared01.fact360 Shared00.fact360 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact939 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic22 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact940 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic22 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact941 : ¬(Finite (sp60)) :=
  propLogic22 _ _ _ fact591 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact942 : ¬(Countable (sp60)) :=
  propLogic27 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact943 : ¬(FirstCountableTopology (sp60)) :=
  propLogic22 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact944 : ¬(SecondCountableTopology (sp60)) :=
  propLogic22 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact945 : BaireSpace (sp60) :=
  propLogic28 _ _ _ Shared01.fact354 Shared00.fact359 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact946 : T0Space (sp60) :=
  propLogic28 _ _ _ Shared01.fact385 Shared00.fact371 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact947 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact948 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact947 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact949 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact948 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact950 : R0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact949 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact951 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact952 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact951 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact953 : T0Space TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact952 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact954 : T1Space TopologyByExample.SequentialFan :=
  propLogic37 _ _ _ fact950 fact953 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact955 : T1Space (sp64) :=
  propLogic51 _ _ fact954 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact956 : TopologyByExample.TDSpace (sp64) :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp64)))
private theorem fact957 : TopologyByExample.TDSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact383 fact956 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact958 : T1Space (sp55) :=
  propLogic28 _ _ _ Shared01.fact386 fact955 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact959 : TopologyByExample.KCSpace (sp64) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact960 : TopologyByExample.KCSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact359 fact959 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact961 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact962 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact961 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact963 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic39 _ _ _ fact949 fact962 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact964 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact965 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic38 _ _ _ fact963 fact964 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact966 : ¬(T2Space (sp64)) :=
  propLogic53 _ _ _ fact965 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact967 : ¬(T2Space (sp55)) :=
  propLogic22 _ _ _ fact966 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact968 : TopologyByExample.DSpace (sp64) :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp64)))
private theorem fact969 : TopologyByExample.DSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact369 fact968 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact970 : T25Space TopologyByExample.SequentialFan :=
  propLogic15 _ _ _ fact953 fact949 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact971 : T2Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact972 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic54 _ _ _ _ _ _ _ _ _ _ fact971 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact973 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact387 fact972 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact974 : TopologyByExample.SoberSpace (sp64) :=
  propLogic52 _ _ _ _ _ _ _ _ _ _ fact971 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact975 : TopologyByExample.SoberSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact382 fact974 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact976 : ¬(FirstCountableTopology (sp64)) :=
  propLogic31 _ _ fact964 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact977 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp64)))
private theorem fact978 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic22 _ _ _ fact977 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact979 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic8 _ _ _ fact956 fact977 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp64)))
private theorem fact980 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic22 _ _ _ fact979 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact981 : Countable (sp64) :=
  propLogic51 _ _ fact961 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact982 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact964 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact983 : ¬(SecondCountableTopology (sp64)) :=
  propLogic31 _ _ fact982 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact984 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic5 _ _ _ fact981 fact983 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp64)))
private theorem fact985 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp64)))
private theorem fact986 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic22 _ _ _ fact985 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact987 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic22 _ _ _ fact984 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact988 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact989 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ fact988 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact990 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic18 _ _ _ fact974 fact989 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp64)))
private theorem fact991 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic22 _ _ _ fact990 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact992 : ¬(CompactSpace (sp55)) :=
  propLogic27 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact993 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic22 _ _ _ fact989 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact994 : ¬(PrespectralSpace (sp64)) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp64)))
private theorem fact995 : ¬(PrespectralSpace (sp55)) :=
  propLogic22 _ _ _ fact994 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact996 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic49 _ _ _ _ _ _ _ _ _ _ fact971 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact997 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact360 fact996 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact998 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact952 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact999 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact982 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic122 _ _ _ _ _ fact961 fact954 fact998 fact999 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic31 _ _ fact1000 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact1002 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic22 _ _ _ fact1001 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1003 : ¬(CompletelyRegularSpace (sp64)) :=
  propLogic50 _ _ _ _ fact954 fact965 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic2 _ _ fact1003 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp64)))
private theorem fact1005 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic22 _ _ _ fact1004 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1006 : ¬(Finite (sp64)) :=
  propLogic55 _ _ fact999 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1007 : ¬(Finite (sp55)) :=
  propLogic22 _ _ _ fact1006 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1008 : ¬(Countable (sp55)) :=
  propLogic27 _ _ _ Shared01.fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1009 : ¬(FirstCountableTopology (sp55)) :=
  propLogic22 _ _ _ fact976 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1010 : ¬(SecondCountableTopology (sp55)) :=
  propLogic22 _ _ _ fact983 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1011 : BaireSpace (sp64) :=
  propLogic48 _ _ fact998 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact1012 : BaireSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact354 fact1011 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1013 : T0Space (sp64) :=
  propLogic51 _ _ fact953 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1014 : T0Space (sp55) :=
  propLogic28 _ _ _ Shared01.fact385 fact1013 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact1015 : TopologyByExample.TDSpace (sp22) :=
  propLogic80 _ _ _ Shared00.fact370 Shared03.fact522 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1016 : ¬(T1Space (sp22)) :=
  propLogic30 _ _ _ Shared03.fact525 («conditional_rule.sum-t1» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact558 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1018 : ¬(T2Space (sp22)) :=
  propLogic30 _ _ _ Shared03.fact569 («conditional_rule.sum-t2» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1019 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact506 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact519 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact520 («conditional_rule.sum-sober» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic21 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact554 («conditional_rule.sum-scott» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic21 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic21 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1026 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic21 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1027 : CompactSpace (sp22) :=
  propLogic80 _ _ _ Shared00.fact361 Shared03.fact496 («conditional_rule.sum-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1028 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic21 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1029 : ¬(PrespectralSpace (sp22)) :=
  propLogic21 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1030 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic80 _ _ _ Shared00.fact360 Shared01.fact148 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic21 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic30 _ _ _ Shared03.fact577 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1033 : ¬(Finite (sp22)) :=
  propLogic30 _ _ _ Shared03.fact555 («conditional_rule.sum-finite» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1034 : ¬(Countable (sp22)) :=
  propLogic30 _ _ _ Shared03.fact551 («conditional_rule.sum-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1035 : ¬(FirstCountableTopology (sp22)) :=
  propLogic21 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1036 : ¬(SecondCountableTopology (sp22)) :=
  propLogic30 _ _ _ Shared03.fact516 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1037 : BaireSpace (sp22) :=
  propLogic80 _ _ _ Shared00.fact359 Shared03.fact492 («conditional_rule.sum-baire» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1038 : T0Space (sp22) :=
  propLogic80 _ _ _ Shared00.fact371 Shared03.fact518 («conditional_rule.sum-t0» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1039 : TopologyByExample.TDSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact464 Shared00.fact370 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1040 : T1Space (sp47) :=
  propLogic80 _ _ _ Shared03.fact434 Shared00.fact364 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1041 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic21 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1042 : ¬(T2Space (sp47)) :=
  propLogic21 _ _ _ Shared02.fact177 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1043 : TopologyByExample.DSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact435 Shared00.fact365 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1044 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic21 _ _ _ Shared03.fact436 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1045 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic21 _ _ _ Shared03.fact437 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic21 _ _ _ Shared03.fact432 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1047 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic21 _ _ _ Shared03.fact465 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1048 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic21 _ _ _ Shared03.fact439 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1049 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic21 _ _ _ Shared03.fact438 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1050 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic30 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1051 : CompactSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact616 Shared00.fact361 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1052 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic30 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1053 : ¬(PrespectralSpace (sp47)) :=
  propLogic30 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1054 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact445 Shared00.fact360 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic30 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1056 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic21 _ _ _ Shared02.fact179 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1057 : ¬(Finite (sp47)) :=
  propLogic21 _ _ _ Shared03.fact458 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1058 : ¬(Countable (sp47)) :=
  propLogic21 _ _ _ Shared03.fact454 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1059 : ¬(FirstCountableTopology (sp47)) :=
  propLogic21 _ _ _ Shared03.fact431 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1060 : ¬(SecondCountableTopology (sp47)) :=
  propLogic21 _ _ _ Shared03.fact457 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1061 : BaireSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact441 Shared00.fact359 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1062 : T0Space (sp47) :=
  propLogic80 _ _ _ Shared03.fact470 Shared00.fact371 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1063 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1064 : ¬(T1Space (sp42)) :=
  propLogic27 _ _ _ Shared02.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic22 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1066 : ¬(T2Space (sp42)) :=
  propLogic22 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1067 : TopologyByExample.DSpace (sp42) :=
  propLogic28 _ _ _ Shared03.fact710 Shared00.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1068 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic28 _ _ _ Shared03.fact541 Shared00.fact373 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1069 : TopologyByExample.SoberSpace (sp42) :=
  propLogic28 _ _ _ Shared03.fact540 Shared00.fact369 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic22 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic22 _ _ _ fact569 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic22 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic22 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1074 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1075 : CompactSpace (sp42) :=
  propLogic28 _ _ _ Shared03.fact546 Shared00.fact361 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1076 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1077 : ¬(PrespectralSpace (sp42)) :=
  propLogic22 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1078 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic28 _ _ _ Shared02.fact767 Shared00.fact360 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic22 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1081 : ¬(Finite (sp42)) :=
  propLogic22 _ _ _ fact591 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1082 : ¬(Countable (sp42)) :=
  propLogic27 _ _ _ Shared03.fact671 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1083 : ¬(FirstCountableTopology (sp42)) :=
  propLogic22 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1084 : ¬(SecondCountableTopology (sp42)) :=
  propLogic22 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1085 : BaireSpace (sp42) :=
  propLogic28 _ _ _ Shared02.fact766 Shared00.fact359 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1086 : T0Space (sp42) :=
  propLogic28 _ _ _ Shared03.fact566 Shared00.fact371 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1087 : TopologyByExample.TDSpace (sp50) :=
  propLogic80 _ _ _ Shared01.fact1092 Shared00.fact370 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1088 : T1Space (sp50) :=
  propLogic80 _ _ _ Shared01.fact1096 Shared00.fact364 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic30 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1090 : ¬(T2Space (sp50)) :=
  propLogic30 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1091 : TopologyByExample.DSpace (sp50) :=
  propLogic80 _ _ _ Shared01.fact1088 Shared00.fact365 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1092 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic80 _ _ _ Shared01.fact1097 Shared00.fact373 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1093 : TopologyByExample.SoberSpace (sp50) :=
  propLogic80 _ _ _ Shared01.fact1090 Shared00.fact369 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1094 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic30 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1095 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic30 _ _ _ fact569 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic30 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic30 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1098 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic30 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1099 : CompactSpace (sp50) :=
  propLogic80 _ _ _ Shared01.fact1080 Shared00.fact361 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1100 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic30 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1101 : ¬(PrespectralSpace (sp50)) :=
  propLogic30 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1102 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic80 _ _ _ Shared01.fact1079 Shared00.fact360 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1103 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic30 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic30 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1105 : ¬(Finite (sp50)) :=
  propLogic30 _ _ _ fact591 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1106 : ¬(Countable (sp50)) :=
  propLogic21 _ _ _ Shared01.fact1085 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1107 : ¬(FirstCountableTopology (sp50)) :=
  propLogic30 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1108 : ¬(SecondCountableTopology (sp50)) :=
  propLogic30 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1109 : BaireSpace (sp50) :=
  propLogic80 _ _ _ Shared01.fact1076 Shared00.fact359 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1110 : T0Space (sp50) :=
  propLogic80 _ _ _ Shared01.fact1095 Shared00.fact371 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1111 : TopologyByExample.TDSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1092 fact956 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1112 : T1Space (sp46) :=
  propLogic80 _ _ _ Shared01.fact1096 fact955 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1113 : TopologyByExample.KCSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1078 fact959 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1114 : ¬(T2Space (sp46)) :=
  propLogic30 _ _ _ fact966 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1115 : TopologyByExample.DSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1088 fact968 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1116 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1097 fact972 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1117 : TopologyByExample.SoberSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1090 fact974 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1118 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic30 _ _ _ fact977 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1119 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic30 _ _ _ fact979 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1120 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic30 _ _ _ fact985 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1121 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic30 _ _ _ fact984 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1122 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic30 _ _ _ fact990 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1123 : CompactSpace (sp64) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1124 : CompactSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1080 fact1123 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1125 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic30 _ _ _ fact989 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1126 : ¬(PrespectralSpace (sp46)) :=
  propLogic30 _ _ _ fact994 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1127 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1079 fact996 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic30 _ _ _ fact1001 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1129 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic30 _ _ _ fact1004 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1130 : ¬(Finite (sp46)) :=
  propLogic30 _ _ _ fact1006 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1131 : ¬(Countable (sp46)) :=
  propLogic21 _ _ _ Shared01.fact1085 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1132 : ¬(FirstCountableTopology (sp46)) :=
  propLogic30 _ _ _ fact976 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1133 : ¬(SecondCountableTopology (sp46)) :=
  propLogic30 _ _ _ fact983 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1134 : BaireSpace (sp46) :=
  propLogic80 _ _ _ Shared01.fact1076 fact1011 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1135 : T0Space (sp46) :=
  propLogic80 _ _ _ Shared01.fact1095 fact1013 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1136 : TopologyByExample.TDSpace (sp6) :=
  propLogic28 _ _ _ Shared00.fact370 Shared01.fact545 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1137 : ¬(T1Space (sp6)) :=
  propLogic22 _ _ _ Shared01.fact548 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1138 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1139 : ¬(T2Space (sp6)) :=
  propLogic27 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1140 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic22 _ _ _ Shared01.fact528 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1141 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic22 _ _ _ Shared01.fact551 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1142 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic22 _ _ _ Shared01.fact541 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1143 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic27 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1144 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic27 _ _ _ fact569 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1145 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic27 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1146 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic27 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1147 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic27 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1148 : CompactSpace (sp6) :=
  propLogic28 _ _ _ Shared00.fact361 Shared02.fact941 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1149 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic27 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1150 : ¬(PrespectralSpace (sp6)) :=
  propLogic27 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1151 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic22 _ _ _ Shared02.fact939 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1152 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic27 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1153 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1154 : ¬(Finite (sp6)) :=
  propLogic27 _ _ _ fact591 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1155 : Countable (sp6) :=
  propLogic28 _ _ _ Shared00.fact363 Shared01.fact526 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1156 : ¬(FirstCountableTopology (sp6)) :=
  propLogic27 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1157 : ¬(SecondCountableTopology (sp6)) :=
  propLogic27 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1158 : BaireSpace (sp6) :=
  propLogic28 _ _ _ Shared00.fact359 Shared01.fact507 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1159 : T0Space (sp6) :=
  propLogic28 _ _ _ Shared00.fact371 Shared02.fact957 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1160 : TopologyByExample.TDSpace (sp10) :=
  propLogic7 _ _ fact429 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1161 : Nonempty (sp31) := by
  have h2434 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h2434
  have h2433 : Nonempty (sp31) := inferInstance
  exact h2433
private theorem fact1162 : ¬(T1Space (sp10)) :=
  have _h2435 : Nonempty (sp31) := condition1161
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1163 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2438 : Nonempty (sp31) := condition1161
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1164 : ¬(T2Space (sp10)) :=
  have _h2441 : Nonempty (sp31) := condition1161
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1165 : TopologyByExample.DSpace (sp10) :=
  propLogic7 _ _ fact433 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1166 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic24 _ _ fact434 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1167 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic24 _ _ fact435 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1168 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic20 _ _ fact436 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1169 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic34 _ _ _ fact437 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1170 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic24 _ _ fact438 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1171 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic24 _ _ fact439 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1172 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic24 _ _ fact440 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1173 : CompactSpace (sp10) :=
  propLogic7 _ _ fact441 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1174 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic24 _ _ fact442 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1175 : ¬(PrespectralSpace (sp10)) :=
  propLogic24 _ _ fact443 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1176 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic24 _ _ fact444 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1177 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic24 _ _ fact445 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1178 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2470 : Nonempty (sp31) := condition1161
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1179 : ¬(Finite (sp10)) :=
  propLogic24 _ _ fact447 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1180 : Countable (sp10) :=
  propLogic7 _ _ fact448 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1181 : ¬(FirstCountableTopology (sp10)) :=
  propLogic24 _ _ fact449 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1182 : ¬(SecondCountableTopology (sp10)) :=
  propLogic24 _ _ fact450 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1183 : BaireSpace (sp10) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1184 : T0Space (sp10) :=
  propLogic7 _ _ fact452 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1185 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact94 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1186 : ¬(T1Space (sp9)) :=
  propLogic19 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1188 : ¬(T2Space (sp9)) :=
  propLogic19 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1189 : TopologyByExample.DSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact417 fact822 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1190 : TopologyByExample.SoberSpace (sp29) :=
  propLogic10 _ _ _ Shared00.fact369 Shared03.fact982 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1191 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic3 _ _ fact1190 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp29)))
private theorem fact1192 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact419 fact1191 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1193 : TopologyByExample.SoberSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact418 fact1190 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic19 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1195 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  have _h2506 : Nonempty (sp66) := condition817
  have _h2507 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic33 _ _ _ _ _ fact569 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic23 _ _ _ fact1195 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp29)) :=
  have _h2512 : Nonempty (sp66) := condition817
  have _h2513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact572 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic23 _ _ _ fact1197 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1199 : ¬(TopologyByExample.CSpace (sp29)) :=
  have _h2518 : Nonempty (sp66) := condition817
  have _h2519 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact571 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1200 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic23 _ _ _ fact1199 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1201 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic23 _ _ _ fact830 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1202 : CompactSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact421 fact832 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1203 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic23 _ _ _ fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1204 : ¬(PrespectralSpace (sp9)) :=
  propLogic23 _ _ _ fact836 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1205 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic23 _ _ _ fact838 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1206 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic23 _ _ _ fact840 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1207 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact430 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1208 : ¬(Finite (sp9)) :=
  propLogic19 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1209 : Countable (sp29) :=
  propLogic10 _ _ _ Shared00.fact363 Shared03.fact1003 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1210 : Countable (sp9) :=
  propLogic29 _ _ _ Shared03.fact138 fact1209 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1211 : ¬(FirstCountableTopology (sp29)) :=
  have _h2544 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic31 _ _ Shared00.fact366 («conditional_rule.product-first-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1212 : ¬(FirstCountableTopology (sp9)) :=
  propLogic23 _ _ _ fact1211 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1213 : ¬(SecondCountableTopology (sp29)) :=
  have _h2549 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic31 _ _ Shared00.fact368 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1214 : ¬(SecondCountableTopology (sp9)) :=
  propLogic23 _ _ _ fact1213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1215 : BaireSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact420 fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1216 : T0Space (sp9) :=
  propLogic29 _ _ _ Shared03.fact93 fact849 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1217 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2557 : Nonempty (sp66) := condition817
  have _h2558 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic61 _ _ _ Shared02.fact350 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1218 : ¬(T2Space (sp29)) :=
  have _h2561 : Nonempty (sp66) := condition817
  have _h2562 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact357 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp29)) :=
  have _h2565 : Nonempty (sp66) := condition817
  have _h2566 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic21 _ _ _ fact567 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1220 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2569 : Nonempty (sp66) := condition817
  have _h2570 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact360 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1221 : ¬(Finite (sp29)) :=
  have _h2573 : Nonempty (sp66) := condition817
  have _h2574 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition488
  propLogic30 _ _ _ Shared02.fact348 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1222 : TopologyByExample.TDSpace (sp38) :=
  propLogic80 _ _ _ Shared00.fact370 Shared03.fact776 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1223 : T1Space (sp38) :=
  propLogic80 _ _ _ Shared00.fact364 Shared03.fact775 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1224 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic21 _ _ _ Shared00.fact367 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1225 : ¬(T2Space (sp38)) :=
  propLogic21 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1226 : TopologyByExample.DSpace (sp38) :=
  propLogic80 _ _ _ Shared00.fact365 Shared03.fact797 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1227 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic80 _ _ _ Shared00.fact373 Shared02.fact1120 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1228 : TopologyByExample.SoberSpace (sp38) :=
  propLogic80 _ _ _ Shared00.fact369 Shared03.fact805 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic21 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1230 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic21 _ _ _ fact569 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic21 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1232 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic21 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1233 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic21 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1234 : CompactSpace (sp38) :=
  propLogic80 _ _ _ Shared00.fact361 Shared02.fact1105 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1235 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic21 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1236 : ¬(PrespectralSpace (sp38)) :=
  propLogic21 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1237 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact787 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic21 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1239 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic21 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1240 : ¬(Finite (sp38)) :=
  propLogic21 _ _ _ fact591 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1241 : Countable (sp38) :=
  propLogic80 _ _ _ Shared00.fact363 Shared03.fact795 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1242 : ¬(FirstCountableTopology (sp38)) :=
  propLogic21 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1243 : ¬(SecondCountableTopology (sp38)) :=
  propLogic21 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1244 : BaireSpace (sp38) :=
  propLogic80 _ _ _ Shared00.fact359 Shared03.fact784 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1245 : T0Space (sp38) :=
  propLogic80 _ _ _ Shared00.fact371 Shared03.fact808 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1246 : TopologyByExample.TDSpace (sp41) :=
  propLogic28 _ _ _ Shared02.fact296 fact956 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1247 : T1Space (sp41) :=
  propLogic28 _ _ _ Shared02.fact292 fact955 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1248 : TopologyByExample.KCSpace (sp41) :=
  propLogic28 _ _ _ Shared02.fact284 fact959 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1249 : ¬(T2Space (sp41)) :=
  propLogic22 _ _ _ fact966 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1250 : TopologyByExample.DSpace (sp41) :=
  propLogic28 _ _ _ Shared02.fact293 fact968 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1251 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic28 _ _ _ Shared02.fact299 fact972 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1252 : TopologyByExample.SoberSpace (sp41) :=
  propLogic28 _ _ _ Shared02.fact289 fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic27 _ _ _ Shared02.fact276 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1254 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact279 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact278 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1257 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1258 : ¬(CompactSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact287 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1259 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact275 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1260 : ¬(PrespectralSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1261 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic28 _ _ _ Shared02.fact285 fact996 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact295 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic22 _ _ _ fact1004 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1264 : ¬(Finite (sp41)) :=
  propLogic27 _ _ _ Shared02.fact294 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1265 : Countable (sp41) :=
  propLogic28 _ _ _ Shared02.fact291 fact981 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1266 : ¬(FirstCountableTopology (sp41)) :=
  propLogic22 _ _ _ fact976 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1267 : ¬(SecondCountableTopology (sp41)) :=
  propLogic22 _ _ _ fact983 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1268 : BaireSpace (sp41) :=
  propLogic28 _ _ _ Shared02.fact281 fact1011 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1269 : T0Space (sp41) :=
  propLogic28 _ _ _ Shared02.fact298 fact1013 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1270 : TopologyByExample.TDSpace (sp37) :=
  propLogic80 _ _ _ Shared00.fact370 Shared03.fact653 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(T1Space (sp37)) :=
  propLogic30 _ _ _ Shared03.fact656 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact1012 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : ¬(T2Space (sp37)) :=
  propLogic30 _ _ _ Shared03.fact1031 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact640 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact650 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact651 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic21 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1278 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic21 _ _ _ fact569 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic21 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1280 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic21 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1281 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic21 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1282 : CompactSpace (sp37) :=
  propLogic80 _ _ _ Shared00.fact361 Shared00.fact316 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1283 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic21 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1284 : ¬(PrespectralSpace (sp37)) :=
  propLogic21 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1285 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic80 _ _ _ Shared00.fact360 Shared00.fact315 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic21 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1287 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact1035 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1288 : ¬(Finite (sp37)) :=
  propLogic30 _ _ _ Shared03.fact1007 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1289 : Countable (sp37) :=
  propLogic80 _ _ _ Shared00.fact363 Shared03.fact646 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1290 : ¬(FirstCountableTopology (sp37)) :=
  propLogic21 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1291 : ¬(SecondCountableTopology (sp37)) :=
  propLogic21 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1292 : BaireSpace (sp37) :=
  propLogic80 _ _ _ Shared00.fact359 Shared03.fact636 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1293 : T0Space (sp37) :=
  propLogic80 _ _ _ Shared00.fact371 Shared03.fact649 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1294 : TopologyByExample.TDSpace (sp43) :=
  propLogic7 _ _ fact646 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1295 : ¬(T1Space (sp43)) :=
  have _h2723 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2726 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1297 : ¬(T2Space (sp43)) :=
  have _h2729 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1298 : TopologyByExample.DSpace (sp43) :=
  propLogic7 _ _ fact652 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1299 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic24 _ _ fact654 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1300 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic24 _ _ fact656 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1301 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic20 _ _ fact658 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1302 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic34 _ _ _ fact660 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic24 _ _ fact662 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1304 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic24 _ _ fact664 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1305 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic24 _ _ fact666 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1306 : CompactSpace (sp43) :=
  propLogic7 _ _ fact693 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1307 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic24 _ _ fact669 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1308 : ¬(PrespectralSpace (sp43)) :=
  propLogic24 _ _ fact671 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1309 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic7 _ _ fact673 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1310 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic24 _ _ fact675 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1311 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2758 : Nonempty (sp67) := condition648
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1312 : ¬(Finite (sp43)) :=
  propLogic24 _ _ fact678 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1313 : Countable (sp43) :=
  propLogic7 _ _ fact680 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1314 : ¬(FirstCountableTopology (sp43)) :=
  propLogic24 _ _ fact682 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1315 : ¬(SecondCountableTopology (sp43)) :=
  propLogic24 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1316 : BaireSpace (sp43) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1317 : T0Space (sp43) :=
  propLogic7 _ _ fact688 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1318 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic27 _ _ _ Shared03.fact94 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1319 : ¬(T1Space (sp39)) :=
  propLogic27 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic27 _ _ _ Shared03.fact425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1321 : ¬(T2Space (sp39)) :=
  propLogic27 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1322 : TopologyByExample.DSpace (sp39) :=
  propLogic28 _ _ _ Shared03.fact417 Shared00.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1323 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic28 _ _ _ Shared03.fact419 Shared00.fact373 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1324 : TopologyByExample.SoberSpace (sp39) :=
  propLogic28 _ _ _ Shared03.fact418 Shared00.fact369 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic27 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic22 _ _ _ fact569 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic22 _ _ _ fact572 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic22 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1329 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic22 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1330 : CompactSpace (sp39) :=
  propLogic28 _ _ _ Shared03.fact421 Shared00.fact361 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1331 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic22 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1332 : ¬(PrespectralSpace (sp39)) :=
  propLogic22 _ _ _ fact581 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1333 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic28 _ _ _ Shared03.fact110 Shared00.fact360 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1334 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic22 _ _ _ fact586 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic27 _ _ _ Shared03.fact430 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1336 : ¬(Finite (sp39)) :=
  propLogic27 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1337 : Countable (sp39) :=
  propLogic28 _ _ _ Shared03.fact138 Shared00.fact363 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1338 : ¬(FirstCountableTopology (sp39)) :=
  propLogic22 _ _ _ Shared00.fact366 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1339 : ¬(SecondCountableTopology (sp39)) :=
  propLogic22 _ _ _ Shared00.fact368 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1340 : BaireSpace (sp39) :=
  propLogic28 _ _ _ Shared03.fact420 Shared00.fact359 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1341 : T0Space (sp39) :=
  propLogic28 _ _ _ Shared03.fact93 Shared00.fact371 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1342 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic22 _ _ _ Shared00.fact855 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1343 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic23 _ _ _ fact1342 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1344 : ¬(T1Space (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1087 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1345 : ¬(T1Space (sp2)) :=
  propLogic23 _ _ _ fact1344 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1346 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1074 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1347 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic23 _ _ _ fact1346 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1348 : ¬(T2Space (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1089 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1349 : ¬(T2Space (sp2)) :=
  propLogic23 _ _ _ fact1348 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1350 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1068 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1351 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic23 _ _ _ fact1350 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1352 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1082 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1353 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic23 _ _ _ fact1352 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1354 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1083 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1355 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic23 _ _ _ fact1354 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1356 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic22 _ _ _ Shared00.fact831 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1357 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic23 _ _ _ fact1356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1358 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic28 _ _ _ Shared02.fact1077 Shared00.fact853 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1359 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic29 _ _ _ Shared02.fact810 fact1358 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1360 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic22 _ _ _ Shared00.fact834 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1361 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic23 _ _ _ fact1360 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1362 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic19 _ _ _ Shared03.fact584 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1363 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic28 _ _ _ Shared02.fact1064 Shared00.fact847 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1364 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact599 fact1363 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1365 : CompactSpace (sp7) :=
  propLogic28 _ _ _ Shared02.fact1058 Shared00.fact844 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1366 : CompactSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact596 fact1365 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1367 : LocallyCompactSpace (sp7) :=
  propLogic28 _ _ _ Shared02.fact1063 Shared00.fact851 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1368 : LocallyCompactSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact589 fact1367 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1369 : ¬(PrespectralSpace (sp7)) :=
  propLogic22 _ _ _ Shared00.fact845 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1370 : ¬(PrespectralSpace (sp2)) :=
  propLogic23 _ _ _ fact1369 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1371 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic22 _ _ _ Shared00.fact842 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1372 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic23 _ _ _ fact1371 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1373 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic22 _ _ _ Shared00.fact852 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1374 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic23 _ _ _ fact1373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1375 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1093 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1376 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic23 _ _ _ fact1375 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1377 : ¬(Finite (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1070 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1378 : ¬(Finite (sp2)) :=
  propLogic23 _ _ _ fact1377 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1379 : ¬(Countable (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1066 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1380 : ¬(Countable (sp2)) :=
  propLogic23 _ _ _ fact1379 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1381 : FirstCountableTopology (sp7) :=
  propLogic28 _ _ _ Shared02.fact1072 Shared00.fact850 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1382 : FirstCountableTopology (sp2) :=
  propLogic29 _ _ _ Shared03.fact603 fact1381 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1383 : ¬(SecondCountableTopology (sp7)) :=
  propLogic27 _ _ _ Shared02.fact1080 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1384 : ¬(SecondCountableTopology (sp2)) :=
  propLogic23 _ _ _ fact1383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1385 : BaireSpace (sp7) :=
  propLogic28 _ _ _ Shared02.fact1052 Shared00.fact840 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1386 : BaireSpace (sp2) :=
  propLogic29 _ _ _ Shared02.fact791 fact1385 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1387 : T0Space (sp7) :=
  propLogic28 _ _ _ Shared02.fact1079 Shared00.fact856 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1388 : T0Space (sp2) :=
  propLogic29 _ _ _ Shared03.fact579 fact1387 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp7)))
private theorem fact1389 : TopologyByExample.CSpace (sp7) :=
  propLogic28 _ _ _ Shared00.fact338 Shared00.fact841 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1390 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1085 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1391 : ¬(T1Space (sp8)) :=
  propLogic27 _ _ _ Shared03.fact726 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1392 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic27 _ _ _ Shared03.fact713 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1393 : ¬(T2Space (sp8)) :=
  propLogic27 _ _ _ Shared03.fact728 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1394 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1069 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1395 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1091 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1396 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1084 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1397 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1050 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1398 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic28 _ _ _ Shared01.fact402 Shared02.fact1078 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1399 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1051 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1400 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1054 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1401 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact707 Shared02.fact1065 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1402 : CompactSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact1048 Shared02.fact1059 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1403 : LocallyCompactSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact706 Shared02.fact1076 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1404 : PrespectralSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact704 Shared02.fact1061 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1405 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic27 _ _ _ Shared03.fact700 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1406 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic27 _ _ _ Shared02.fact1013 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1407 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic27 _ _ _ Shared03.fact733 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1408 : ¬(Finite (sp8)) :=
  propLogic27 _ _ _ Shared01.fact395 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1409 : ¬(Countable (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1067 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1410 : FirstCountableTopology (sp8) :=
  propLogic28 _ _ _ Shared03.fact1058 Shared02.fact1073 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1411 : ¬(SecondCountableTopology (sp8)) :=
  propLogic22 _ _ _ Shared02.fact1081 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1412 : BaireSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact697 Shared02.fact1053 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1413 : T0Space (sp8) :=
  propLogic28 _ _ _ Shared03.fact720 Shared02.fact1086 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1414 : TopologyByExample.TDSpace (sp49) :=
  propLogic28 _ _ _ Shared01.fact383 Shared03.fact522 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1415 : ¬(T1Space (sp49)) :=
  propLogic22 _ _ _ Shared03.fact525 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1416 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact558 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1417 : ¬(T2Space (sp49)) :=
  propLogic22 _ _ _ Shared03.fact569 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1418 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact506 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1419 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact519 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1420 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact520 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1421 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic27 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1422 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact554 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1423 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic27 _ _ _ Shared01.fact348 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1424 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic27 _ _ _ Shared01.fact357 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1425 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic28 _ _ _ Shared01.fact364 Shared03.fact503 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1426 : ¬(CompactSpace (sp49)) :=
  propLogic27 _ _ _ Shared01.fact361 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1427 : LocallyCompactSpace (sp49) :=
  propLogic28 _ _ _ Shared01.fact375 Shared03.fact502 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1428 : ¬(PrespectralSpace (sp49)) :=
  propLogic27 _ _ _ Shared01.fact362 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1429 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic28 _ _ _ Shared01.fact360 Shared01.fact148 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1430 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic27 _ _ _ Shared01.fact377 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1431 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact577 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1432 : ¬(Finite (sp49)) :=
  propLogic22 _ _ _ Shared03.fact555 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1433 : ¬(Countable (sp49)) :=
  propLogic22 _ _ _ Shared03.fact551 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1434 : FirstCountableTopology (sp49) :=
  propLogic28 _ _ _ Shared01.fact374 Shared03.fact509 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1435 : ¬(SecondCountableTopology (sp49)) :=
  propLogic22 _ _ _ Shared03.fact516 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1436 : BaireSpace (sp49) :=
  propLogic28 _ _ _ Shared01.fact354 Shared03.fact492 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1437 : T0Space (sp49) :=
  propLogic28 _ _ _ Shared01.fact385 Shared03.fact518 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1438 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1085 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1439 : ¬(T1Space (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1088 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1440 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1075 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1441 : ¬(T2Space (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1090 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1442 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1069 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1443 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1091 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1444 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1084 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1445 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1050 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1446 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact932 Shared02.fact1078 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1447 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1051 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1448 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1054 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1449 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact921 Shared02.fact1065 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1450 : CompactSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact1098 Shared02.fact1059 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1451 : LocallyCompactSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact908 Shared02.fact1076 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1452 : ¬(PrespectralSpace (sp4)) :=
  propLogic19 _ _ _ Shared01.fact904 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1453 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact917 Shared02.fact1057 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1454 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic19 _ _ _ Shared01.fact1100 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1455 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1094 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1456 : ¬(Finite (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1071 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1457 : ¬(Countable (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1067 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1458 : FirstCountableTopology (sp4) :=
  propLogic29 _ _ _ Shared01.fact1099 Shared02.fact1073 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1459 : ¬(SecondCountableTopology (sp4)) :=
  propLogic23 _ _ _ Shared02.fact1081 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1460 : BaireSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact912 Shared02.fact1053 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1461 : T0Space (sp4) :=
  propLogic29 _ _ _ Shared01.fact899 Shared02.fact1086 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1462 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic27 _ _ _ Shared01.fact925 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1463 : ¬(T1Space (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1087 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1464 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1074 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1465 : ¬(T2Space (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1089 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1466 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1068 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1467 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1082 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1468 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1083 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1469 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic27 _ _ _ Shared01.fact902 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1470 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic28 _ _ _ Shared01.fact932 Shared02.fact1077 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1471 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic27 _ _ _ Shared01.fact905 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1472 : TopologyByExample.CSpace (sp24) :=
  propLogic28 _ _ _ Shared01.fact907 Shared00.fact338 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1473 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic28 _ _ _ Shared01.fact921 Shared02.fact1064 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1474 : CompactSpace (sp24) :=
  propLogic28 _ _ _ Shared01.fact1098 Shared02.fact1058 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1475 : LocallyCompactSpace (sp24) :=
  propLogic28 _ _ _ Shared01.fact908 Shared02.fact1063 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1476 : ¬(PrespectralSpace (sp24)) :=
  propLogic27 _ _ _ Shared01.fact904 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1477 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic28 _ _ _ Shared01.fact917 Shared02.fact1056 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1478 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic27 _ _ _ Shared01.fact1100 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1093 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1480 : ¬(Finite (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1070 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1481 : ¬(Countable (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1066 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1482 : FirstCountableTopology (sp24) :=
  propLogic28 _ _ _ Shared01.fact1099 Shared02.fact1072 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : ¬(SecondCountableTopology (sp24)) :=
  propLogic22 _ _ _ Shared02.fact1080 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1484 : BaireSpace (sp24) :=
  propLogic28 _ _ _ Shared01.fact912 Shared02.fact1052 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : T0Space (sp24) :=
  propLogic28 _ _ _ Shared01.fact899 Shared02.fact1079 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1486 : TopologyByExample.ScatteredSpace (sp51) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1487 : T0Space (sp51) :=
  propLogic3 _ _ fact1486 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp51)))
private theorem fact1488 : AlexandrovDiscrete (sp51) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1489 : TopologyByExample.TDSpace (sp51) :=
  propLogic39 _ _ _ fact1487 fact1488 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp51)))
private theorem fact1490 : PreirreducibleSpace (sp51) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1491 : ∀ S : Set (Set (sp51)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact1490 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp51)))
private theorem fact1492 : ¬(Countable (sp51)) :=
  have h3120 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3120
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3120
    exact (not_countable))
private theorem fact1493 : ¬(DiscreteTopology (sp51)) :=
  propLogic46 _ _ _ fact1491 fact1492 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp51)) (h1 := h1))
private theorem fact1494 : ¬(T1Space (sp51)) :=
  propLogic36 _ _ _ fact1488 fact1493 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp51)))
private theorem fact1495 : FirstCountableTopology (sp51) :=
  propLogic3 _ _ fact1488 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp51)))
private theorem fact1496 : ¬(Finite (sp51)) :=
  have h3130 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3130
  have h3131 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3130
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3131
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3130
    let h_infinite := h3131
    exact (Infinite.not_finite))
private theorem fact1497 : ¬(Subsingleton (sp51)) :=
  propLogic2 _ _ fact1496 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp51)))
private theorem fact1498 : ¬(T2Space (sp51)) :=
  propLogic36 _ _ _ fact1490 fact1497 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp51)))
private theorem fact1499 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp51)) :=
  propLogic36 _ _ _ fact1495 fact1498 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp51)))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic1 _ _ fact1499 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp51)))
private theorem fact1501 : TopologyByExample.DSpace (sp51) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1502 : TopologyByExample.BSpace (sp51) :=
  propLogic3 _ _ fact1488 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp51)))
private theorem fact1503 : TopologyByExample.CSpace (sp51) :=
  propLogic3 _ _ fact1502 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp51)))
private theorem fact1504 : TopologyByExample.SoberSpace (sp51) :=
  propLogic37 _ _ _ fact1503 fact1501 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp51)))
private theorem fact1505 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic3 _ _ fact1504 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact1506 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic37 _ _ _ fact1503 fact1501 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp51)))
private theorem fact1507 : LocallyCompactSpace (sp51) :=
  propLogic3 _ _ fact1488 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp51)))
private theorem fact1508 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic0 _ _ fact1507 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp51)))
private theorem fact1509 : ¬(LindelofSpace (sp51)) :=
  have h3153 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3153
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3153
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1510 : ¬(SigmaCompactSpace (sp51)) :=
  propLogic2 _ _ fact1509 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp51)))
private theorem fact1511 : ¬(CompactSpace (sp51)) :=
  propLogic1 _ _ fact1510 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp51)))
private theorem fact1512 : PrespectralSpace (sp51) :=
  propLogic3 _ _ fact1502 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp51)))
private theorem fact1513 : TopologyByExample.CoherentSpace (sp51) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1514 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic123 _ _ _ _ fact1488 fact1501 fact1496 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp51)))
private theorem fact1515 : LocallyConnectedSpace (sp51) :=
  propLogic3 _ _ fact1490 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp51)))
private theorem fact1516 : ¬(TopologyByExample.CountablyMetacompactSpace (sp51)) :=
  have h3166 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3166
  have h3167 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3166
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3167
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3166
    let h_infinite := h3167
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1517 : ¬(TopologyByExample.CountablyParacompactSpace (sp51)) :=
  propLogic2 _ _ fact1516 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp51)))
private theorem fact1518 : ¬(PerfectlyNormalSpace (sp51)) :=
  propLogic2 _ _ fact1517 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp51)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic36 _ _ _ fact1515 fact1518 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp51)))
private theorem fact1520 : ¬(SecondCountableTopology (sp51)) :=
  propLogic2 _ _ fact1509 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp51)))
private theorem fact1521 : BaireSpace (sp51) :=
  propLogic0 _ _ fact1486 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp51)))
private theorem fact1522 : TopologyByExample.TDSpace (sp14) :=
  propLogic7 _ _ fact767 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1523 : Nonempty (sp40) := by
  have h3179 : Nonempty (ℝ × ℝ) := condition380
  let : Nonempty (ℝ × ℝ) := h3179
  have h3178 : Nonempty (sp40) := inferInstance
  exact h3178
private theorem fact1524 : ¬(T1Space (sp14)) :=
  have _h3180 : Nonempty (sp40) := condition1523
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1525 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3183 : Nonempty (sp40) := condition1523
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1526 : ¬(T2Space (sp14)) :=
  have _h3186 : Nonempty (sp40) := condition1523
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1527 : TopologyByExample.DSpace (sp14) :=
  propLogic7 _ _ fact771 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1528 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic24 _ _ fact772 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic24 _ _ fact773 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1530 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic20 _ _ fact774 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1531 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic34 _ _ _ fact775 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic24 _ _ fact776 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1533 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic24 _ _ fact777 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1534 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic7 _ _ fact778 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1535 : ¬(CompactSpace (sp14)) :=
  propLogic24 _ _ fact779 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1536 : LocallyCompactSpace (sp14) :=
  propLogic7 _ _ fact780 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1537 : ¬(PrespectralSpace (sp14)) :=
  propLogic24 _ _ fact781 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1538 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic24 _ _ fact782 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic24 _ _ fact783 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1540 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3215 : Nonempty (sp40) := condition1523
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1541 : ¬(Finite (sp14)) :=
  propLogic24 _ _ fact785 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1542 : ¬(Countable (sp14)) :=
  propLogic24 _ _ fact786 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1543 : FirstCountableTopology (sp14) :=
  propLogic7 _ _ fact787 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1544 : SecondCountableTopology (sp14) :=
  propLogic7 _ _ fact788 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1545 : BaireSpace (sp14) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1546 : T0Space (sp14) :=
  propLogic7 _ _ fact790 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1547 : TopologyByExample.TDSpace (sp63) :=
  propLogic51 _ _ Shared01.fact383 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1548 : ¬(T1Space (sp63)) :=
  have _h3232 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1549 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3235 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1550 : ¬(T2Space (sp63)) :=
  have _h3238 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1551 : TopologyByExample.DSpace (sp63) :=
  propLogic51 _ _ Shared01.fact369 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1552 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic51 _ _ Shared01.fact387 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1553 : TopologyByExample.SoberSpace (sp63) :=
  propLogic51 _ _ Shared01.fact382 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1554 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic31 _ _ Shared01.fact341 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1555 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic97 _ _ _ Shared01.fact379 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1556 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic55 _ _ Shared01.fact348 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1557 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic55 _ _ Shared01.fact357 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1558 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic51 _ _ Shared01.fact364 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1559 : ¬(CompactSpace (sp63)) :=
  propLogic55 _ _ Shared01.fact361 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1560 : LocallyCompactSpace (sp63) :=
  propLogic51 _ _ Shared01.fact375 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1561 : ¬(PrespectralSpace (sp63)) :=
  propLogic55 _ _ Shared01.fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1562 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic51 _ _ Shared01.fact360 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1563 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic55 _ _ Shared01.fact377 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1564 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3267 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1565 : ¬(Finite (sp63)) :=
  propLogic55 _ _ Shared01.fact371 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1566 : ¬(Countable (sp63)) :=
  propLogic55 _ _ Shared01.fact367 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1567 : FirstCountableTopology (sp63) :=
  propLogic51 _ _ Shared01.fact374 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1568 : SecondCountableTopology (sp63) :=
  propLogic51 _ _ Shared01.fact380 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1569 : BaireSpace (sp63) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1570 : T0Space (sp63) :=
  propLogic51 _ _ Shared01.fact385 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1571 : TopologyByExample.TDSpace (sp65) :=
  propLogic51 _ _ Shared01.fact383 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1572 : ¬(T1Space (sp65)) :=
  have _h3284 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1573 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3287 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1574 : ¬(T2Space (sp65)) :=
  have _h3290 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1575 : TopologyByExample.DSpace (sp65) :=
  propLogic51 _ _ Shared01.fact369 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1576 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic51 _ _ Shared01.fact387 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1577 : TopologyByExample.SoberSpace (sp65) :=
  propLogic51 _ _ Shared01.fact382 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1578 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic55 _ _ Shared01.fact341 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1579 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic55 _ _ Shared01.fact379 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1580 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic55 _ _ Shared01.fact348 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1581 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic55 _ _ Shared01.fact357 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1582 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic51 _ _ Shared01.fact364 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1583 : CompactSpace (sp65) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1584 : LocallyCompactSpace (sp65) :=
  propLogic51 _ _ Shared01.fact375 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1585 : ¬(PrespectralSpace (sp65)) :=
  propLogic55 _ _ Shared01.fact362 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1586 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic51 _ _ Shared01.fact360 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic55 _ _ Shared01.fact377 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1588 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3319 : Nonempty (ℝ × ℝ) := condition380
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1589 : ¬(Finite (sp65)) :=
  propLogic55 _ _ Shared01.fact371 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1590 : ¬(Countable (sp65)) :=
  propLogic55 _ _ Shared01.fact367 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1591 : FirstCountableTopology (sp65) :=
  propLogic51 _ _ Shared01.fact374 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1592 : SecondCountableTopology (sp65) :=
  propLogic51 _ _ Shared01.fact380 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1593 : BaireSpace (sp65) :=
  propLogic51 _ _ Shared01.fact354 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1594 : T0Space (sp65) :=
  propLogic51 _ _ Shared01.fact385 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1595 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact885 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1596 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic21 _ _ _ fact1595 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1597 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact887 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1598 : ¬(T1Space (sp15)) :=
  propLogic21 _ _ _ fact1597 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1600 : ¬(T2Space (sp15)) :=
  propLogic30 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1601 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact873 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1602 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic21 _ _ _ fact1601 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1603 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1604 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1605 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic30 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1606 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1607 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1608 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1609 : RegularSpace (OnePoint ℕ) :=
  propLogic101 _ _ _ _ Shared03.fact203 Shared03.fact224 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact1610 : CompactSpace (OnePoint ℕ) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1611 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic3 _ _ fact1610 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1612 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic10 _ _ _ fact1609 fact1611 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1613 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact1612 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint ℕ)))
private theorem fact1614 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1613 Shared03.fact211 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1615 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ fact1614 Shared03.fact871 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1616 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic80 _ _ _ fact1615 Shared03.fact10 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1617 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic125 _ _ _ Shared03.fact207 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1618 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact1617 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1619 : ¬(CompactSpace (sp15)) :=
  propLogic21 _ _ _ fact1618 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1620 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1612 Shared03.fact209 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1621 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ fact1620 Shared03.fact870 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1622 : LocallyCompactSpace (sp15) :=
  propLogic80 _ _ _ fact1621 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1623 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact864 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1624 : ¬(PrespectralSpace (sp15)) :=
  propLogic21 _ _ _ fact1623 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1625 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic49 _ _ _ _ _ _ _ _ _ _ Shared03.fact203 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1626 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1625 Shared03.fact205 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1627 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ fact1626 Shared03.fact868 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1628 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic80 _ _ _ fact1627 Shared03.fact6 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1629 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic125 _ _ _ Shared03.fact219 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1630 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact1629 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1631 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic21 _ _ _ fact1630 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1632 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1633 : ¬(Finite (sp15)) :=
  propLogic30 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1634 : Countable (OnePoint ℕ) :=
  propLogic51 _ _ Shared03.fact212 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact1635 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1634 Shared03.fact212 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1636 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ fact1635 Shared03.fact872 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1637 : Countable (sp15) :=
  propLogic80 _ _ _ fact1636 Shared03.fact11 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1638 : ¬(FirstCountableTopology (sp15)) :=
  propLogic30 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1639 : ¬(SecondCountableTopology (sp15)) :=
  propLogic30 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1640 : ¬(BaireSpace (sp15)) :=
  propLogic30 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1641 : T0Space (OnePoint ℕ) :=
  propLogic51 _ _ Shared03.fact222 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact1642 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1641 Shared03.fact222 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1643 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ fact1642 Shared03.fact876 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1644 : T0Space (sp15) :=
  propLogic80 _ _ _ fact1643 Shared03.fact22 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1645 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic21 _ _ _ fact1595 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1646 : ¬(T1Space (sp36)) :=
  propLogic21 _ _ _ fact1597 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1647 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact573 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : ¬(T2Space (sp36)) :=
  propLogic30 _ _ _ Shared02.fact586 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1649 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic21 _ _ _ fact1601 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1650 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact411 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1651 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact412 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1652 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic30 _ _ _ Shared02.fact537 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1653 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact576 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1654 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact541 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1655 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact540 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1656 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic80 _ _ _ fact1615 Shared02.fact556 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1657 : ¬(CompactSpace (sp36)) :=
  propLogic21 _ _ _ fact1618 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1658 : LocallyCompactSpace (sp36) :=
  propLogic80 _ _ _ fact1621 Shared02.fact555 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1659 : ¬(PrespectralSpace (sp36)) :=
  propLogic21 _ _ _ fact1623 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1660 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic80 _ _ _ fact1627 Shared01.fact189 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic21 _ _ _ fact1630 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1662 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact590 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1663 : ¬(Finite (sp36)) :=
  propLogic30 _ _ _ Shared02.fact569 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1664 : Countable (sp36) :=
  propLogic80 _ _ _ fact1636 Shared02.fact373 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1665 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3478 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3477 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic103 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact212 Shared03.fact196 h3478
    exact h3477
private theorem fact1666 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic51 _ _ Shared03.fact214 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1667 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3481 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3476 : FirstCountableTopology (OnePoint ℕ) := propLogic39 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1665 fact1666 h3481
    exact h3476
private theorem fact1668 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1667 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1669 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ fact1668 Shared03.fact879 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1670 : FirstCountableTopology (sp36) :=
  propLogic80 _ _ _ fact1669 Shared02.fact396 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1671 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic104 _ _ _ _ _ _ _ _ Shared03.fact196 Shared03.fact212 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1672 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic3 _ _ fact1671 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1673 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1672 Shared03.fact217 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1674 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ fact1673 Shared03.fact878 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1675 : SecondCountableTopology (sp36) :=
  propLogic80 _ _ _ fact1674 Shared02.fact395 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1676 : ¬(BaireSpace (sp36)) :=
  propLogic30 _ _ _ Shared02.fact377 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1677 : T0Space (sp36) :=
  propLogic80 _ _ _ fact1643 Shared02.fact419 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1678 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact37 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1679 : ¬(T1Space (sp23)) :=
  propLogic27 _ _ _ Shared02.fact39 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1680 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact28 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1681 : ¬(T2Space (sp23)) :=
  propLogic27 _ _ _ Shared02.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1682 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact19 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1683 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact41 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1684 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact35 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1685 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic27 _ _ _ Shared02.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1686 : T1Space (OnePoint ℕ) :=
  propLogic51 _ _ Shared03.fact215 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1687 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact1686 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1688 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic20 _ _ Shared03.fact207 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1689 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic13 _ _ _ fact1686 fact1688 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1690 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic8 _ _ _ fact1687 fact1689 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1691 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic126 _ _ _ fact1690 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1692 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic22 _ _ _ fact1691 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1693 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1694 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic8 _ _ _ fact1687 fact1689 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1695 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic126 _ _ _ fact1694 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1696 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic22 _ _ _ fact1695 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1697 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic28 _ _ _ Shared02.fact15 fact1614 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1698 : ¬(CompactSpace (sp23)) :=
  propLogic22 _ _ _ fact1617 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1699 : LocallyCompactSpace (sp23) :=
  propLogic28 _ _ _ Shared02.fact29 fact1620 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1700 : ¬(PrespectralSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact12 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1701 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic28 _ _ _ Shared02.fact9 fact1626 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1702 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1703 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic27 _ _ _ Shared02.fact42 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1704 : ¬(Finite (sp23)) :=
  propLogic27 _ _ _ Shared02.fact23 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1705 : Countable (sp23) :=
  propLogic28 _ _ _ Shared02.fact17 fact1635 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1706 : FirstCountableTopology (sp23) :=
  propLogic28 _ _ _ Shared02.fact26 fact1668 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1707 : SecondCountableTopology (sp23) :=
  propLogic28 _ _ _ Shared02.fact32 fact1673 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1708 : BaireSpace (OnePoint ℕ) :=
  propLogic48 _ _ Shared03.fact201 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1709 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1708 Shared03.fact201 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1710 : BaireSpace (sp23) :=
  propLogic28 _ _ _ Shared02.fact5 fact1709 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1711 : T0Space (sp23) :=
  propLogic28 _ _ _ Shared02.fact38 fact1642 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1712 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact37 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1713 : ¬(T1Space (sp30)) :=
  propLogic27 _ _ _ Shared02.fact39 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1714 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact28 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1715 : ¬(T2Space (sp30)) :=
  propLogic27 _ _ _ Shared02.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1716 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact19 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1717 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact41 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1718 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact35 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1719 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic27 _ _ _ Shared02.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1720 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic22 _ _ _ fact1690 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1721 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1722 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic22 _ _ _ fact1694 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1723 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic28 _ _ _ Shared02.fact15 fact1613 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1724 : CompactSpace (sp30) :=
  propLogic28 _ _ _ Shared02.fact11 fact1610 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1725 : LocallyCompactSpace (sp30) :=
  propLogic28 _ _ _ Shared02.fact29 fact1612 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1726 : ¬(PrespectralSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact12 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1727 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic28 _ _ _ Shared02.fact9 fact1625 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1728 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1729 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact42 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1730 : ¬(Finite (sp30)) :=
  propLogic27 _ _ _ Shared02.fact23 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1731 : Countable (sp30) :=
  propLogic28 _ _ _ Shared02.fact17 fact1634 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1732 : FirstCountableTopology (sp30) :=
  propLogic28 _ _ _ Shared02.fact26 fact1667 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1733 : SecondCountableTopology (sp30) :=
  propLogic28 _ _ _ Shared02.fact32 fact1672 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1734 : BaireSpace (sp30) :=
  propLogic28 _ _ _ Shared02.fact5 fact1708 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1735 : T0Space (sp30) :=
  propLogic28 _ _ _ Shared02.fact38 fact1641 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1736 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic21 _ _ _ fact1596 («conditional_rule.sum-t-d» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1737 : ¬(T1Space (sp3)) :=
  propLogic30 _ _ _ Shared03.fact726 («conditional_rule.sum-t1» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1738 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact713 («conditional_rule.sum-kc-space» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1739 : ¬(T2Space (sp3)) :=
  propLogic30 _ _ _ Shared03.fact728 («conditional_rule.sum-t2» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1740 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic21 _ _ _ fact1602 («conditional_rule.sum-d-space» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1741 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic21 _ _ _ fact1603 («conditional_rule.sum-well-filtered» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1742 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic21 _ _ _ fact1604 («conditional_rule.sum-sober» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1743 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic21 _ _ _ fact1605 («conditional_rule.sum-alexandrov» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1744 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic21 _ _ _ fact1606 («conditional_rule.sum-scott» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1745 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic21 _ _ _ fact1607 («conditional_rule.sum-b-space» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1746 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic21 _ _ _ fact1608 («conditional_rule.sum-c-space» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1747 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic80 _ _ _ fact1616 Shared03.fact707 («conditional_rule.sum-core-compact» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1748 : ¬(CompactSpace (sp3)) :=
  propLogic21 _ _ _ fact1619 («conditional_rule.sum-compact» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1749 : LocallyCompactSpace (sp3) :=
  propLogic80 _ _ _ fact1622 Shared03.fact706 («conditional_rule.sum-locally-compact» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1750 : ¬(PrespectralSpace (sp3)) :=
  propLogic21 _ _ _ fact1624 («conditional_rule.sum-compact-open-basis» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1751 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact700 («conditional_rule.sum-coherent» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1752 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic30 _ _ _ Shared02.fact1013 («conditional_rule.sum-noetherian» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1753 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact733 («conditional_rule.sum-zero-dimensional» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1754 : ¬(Finite (sp3)) :=
  propLogic30 _ _ _ Shared01.fact395 («conditional_rule.sum-finite» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1755 : Countable (sp3) :=
  propLogic80 _ _ _ fact1637 Shared03.fact722 («conditional_rule.sum-countable» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1756 : ¬(FirstCountableTopology (sp3)) :=
  propLogic21 _ _ _ fact1638 («conditional_rule.sum-first-countable» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1757 : ¬(SecondCountableTopology (sp3)) :=
  propLogic21 _ _ _ fact1639 («conditional_rule.sum-second-countable» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1758 : ¬(BaireSpace (sp3)) :=
  propLogic21 _ _ _ fact1640 («conditional_rule.sum-baire» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1759 : T0Space (sp3) :=
  propLogic80 _ _ _ fact1644 Shared03.fact720 («conditional_rule.sum-t0» (X := (sp15)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1760 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact181 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1761 : ¬(T1Space (sp0)) :=
  propLogic27 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1762 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact159 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1763 : ¬(T2Space (sp0)) :=
  propLogic27 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1764 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact149 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1765 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact194 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1766 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact179 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1767 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic27 _ _ _ Shared03.fact97 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1768 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact171 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1769 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact103 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1770 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact108 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1771 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact137 fact1697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1772 : ¬(CompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1773 : LocallyCompactSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact163 fact1699 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1774 : ¬(PrespectralSpace (sp0)) :=
  propLogic22 _ _ _ fact1700 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1775 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact117 fact1701 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1776 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact167 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1777 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact195 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1778 : ¬(Finite (sp0)) :=
  propLogic27 _ _ _ Shared03.fact152 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1779 : Countable (sp0) :=
  propLogic28 _ _ _ Shared03.fact144 fact1705 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1780 : ¬(FirstCountableTopology (sp0)) :=
  propLogic27 _ _ _ Shared03.fact156 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1781 : ¬(SecondCountableTopology (sp0)) :=
  propLogic27 _ _ _ Shared03.fact175 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1782 : BaireSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact104 fact1710 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1783 : T0Space (sp0) :=
  propLogic28 _ _ _ Shared03.fact188 fact1711 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp23)))
private theorem fact1784 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact126 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1785 : ¬(T1Space (sp1)) :=
  propLogic27 _ _ _ Shared02.fact133 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1786 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact105 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1787 : ¬(T2Space (sp1)) :=
  propLogic27 _ _ _ Shared02.fact134 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1788 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact95 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1789 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact136 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1790 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact122 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1791 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic27 _ _ _ Shared02.fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1792 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1793 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact54 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1794 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact58 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1795 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact84 fact1723 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1796 : CompactSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact71 fact1724 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1797 : LocallyCompactSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact108 fact1725 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1798 : ¬(PrespectralSpace (sp1)) :=
  propLogic22 _ _ _ fact1726 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1799 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact65 fact1727 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1800 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact111 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1801 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1802 : ¬(Finite (sp1)) :=
  propLogic27 _ _ _ Shared02.fact99 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1803 : Countable (sp1) :=
  propLogic28 _ _ _ Shared02.fact92 fact1731 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1804 : ¬(FirstCountableTopology (sp1)) :=
  propLogic27 _ _ _ Shared02.fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1805 : ¬(SecondCountableTopology (sp1)) :=
  propLogic27 _ _ _ Shared02.fact118 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1806 : BaireSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact55 fact1734 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1807 : T0Space (sp1) :=
  propLogic28 _ _ _ Shared02.fact132 fact1735 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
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
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact192, realises30⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact194, fact196, fact198, fact200, fact202, fact204, fact206, fact207, fact208, fact209, fact210, fact212, fact213, fact215, fact216, fact218, fact219, fact220, fact221, fact222, fact224, fact226, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact194) (dec_true fact196) (dec_false fact198) (dec_false fact200) (dec_true fact202) (dec_true fact204) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact212) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact226) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact230, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact231, fact232, fact234, fact235, fact236, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact231) (dec_true fact232) (dec_true fact234) (dec_false fact235) (dec_true fact236) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact257, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact281, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact305, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact329, realises83⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact353, realises93⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact377, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact378, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact378) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact404, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact428, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact452, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact476, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact477, fact478, fact479, fact480, fact482, fact485, fact486, fact487, fact490, fact492, fact494, fact496, fact498, fact500, fact502, fact504, fact506, fact507, fact508, fact510, fact512, fact514, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact482) (dec_true fact485) (dec_true fact486) (dec_false fact487) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_true fact498) (dec_false fact500) (dec_false fact502) (dec_false fact504) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact510) (dec_false fact512) (dec_false fact514) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact518, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact519, fact520, fact521, fact522, fact481, fact484, fact483, fact523, fact489, fact491, fact493, fact495, fact497, fact499, fact501, fact503, fact505, fact524, fact525, fact509, fact511, fact513, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact481) (dec_true fact484) (dec_true fact483) (dec_false fact523) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_true fact497) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_false fact505) (dec_false fact524) (dec_false fact525) (dec_true fact509) (dec_false fact511) (dec_false fact513) (dec_false fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact517, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_true fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact549, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact193, fact195, fact197, fact199, fact201, fact203, fact205, fact550, fact551, fact552, fact553, fact211, fact554, fact214, fact555, fact217, fact556, fact557, fact558, fact559, fact223, fact225, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact193) (dec_true fact195) (dec_false fact197) (dec_false fact199) (dec_true fact201) (dec_true fact203) (dec_false fact205) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact211) (dec_false fact554) (dec_false fact214) (dec_false fact555) (dec_true fact217) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_false fact223) (dec_false fact225) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact229, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact568, fact570, fact573, fact574, fact578, fact579, fact580, fact582, fact583, fact587, fact588, fact592, fact593, fact594, fact595, fact596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact560) (dec_true fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_true fact565) (dec_true fact566) (dec_false fact568) (dec_false fact570) (dec_false fact573) (dec_false fact574) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact582) (dec_true fact583) (dec_false fact587) (dec_false fact588) (dec_false fact592) (dec_true fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact597, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact598) (dec_true fact599) (dec_true fact600) (dec_false fact601) (dec_true fact602) (dec_true fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_true fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact621, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact645, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact647, fact649, fact650, fact651, fact653, fact655, fact657, fact659, fact661, fact663, fact665, fact667, fact668, fact670, fact672, fact674, fact676, fact677, fact679, fact681, fact683, fact685, fact687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact647) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact653) (dec_false fact655) (dec_false fact657) (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_false fact665) (dec_false fact667) (dec_true fact668) (dec_false fact670) (dec_false fact672) (dec_true fact674) (dec_false fact676) (dec_false fact677) (dec_false fact679) (dec_true fact681) (dec_false fact683) (dec_false fact685) (dec_false fact687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact689, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact646, fact690, fact691, fact692, fact652, fact654, fact656, fact658, fact660, fact662, fact664, fact666, fact693, fact669, fact671, fact673, fact675, fact694, fact678, fact680, fact682, fact684, fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact646) (dec_true fact690) (dec_false fact691) (dec_false fact692) (dec_true fact652) (dec_false fact654) (dec_false fact656) (dec_false fact658) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_false fact666) (dec_true fact693) (dec_false fact669) (dec_false fact671) (dec_true fact673) (dec_false fact675) (dec_false fact694) (dec_false fact678) (dec_true fact680) (dec_false fact682) (dec_false fact684) (dec_false fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact688, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_true fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact718, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_true fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact742, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_true fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact766, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨fact1, fact0, fact233, fact5, fact49, fact237, fact21, fact11, fact13, fact18, fact17, fact23, fact25, fact22, fact28, fact248, fact31, fact34, fact36, fact15, fact10, fact16, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true fact1) (dec_true fact0) (dec_true fact233) (dec_false fact5) (dec_true fact49) (dec_true fact237) (dec_true fact21) (dec_false fact11) (dec_false fact13) (dec_false fact18) (dec_false fact17) (dec_false fact23) (dec_true fact25) (dec_false fact22) (dec_false fact28) (dec_true fact248) (dec_false fact31) (dec_false fact34) (dec_false fact36) (dec_true fact15) (dec_false fact10) (dec_false fact16) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, fact43, realises192⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_true fact788) (dec_false fact789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact790, realises343⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact814, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact816, fact819, fact820, fact821, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact831, fact833, fact835, fact837, fact839, fact841, fact842, fact843, fact844, fact845, fact846, fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact816) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact831) (dec_true fact833) (dec_false fact835) (dec_false fact837) (dec_false fact839) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact850, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact852, fact854, fact855, fact856, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact866, fact868, fact870, fact872, fact874, fact876, fact877, fact878, fact879, fact880, fact881, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact852) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact866) (dec_true fact868) (dec_false fact870) (dec_false fact872) (dec_false fact874) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact885, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact886, fact887, fact889, fact891, fact892, fact895, fact896, fact898, fact900, fact902, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact912, fact914, fact916, fact918, fact920, fact921⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact886) (dec_false fact887) (dec_false fact889) (dec_false fact891) (dec_true fact892) (dec_true fact895) (dec_true fact896) (dec_false fact898) (dec_false fact900) (dec_false fact902) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact912) (dec_false fact914) (dec_false fact916) (dec_false fact918) (dec_false fact920) (dec_true fact921)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact922, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact851, fact853, fact888, fact890, fact857, fact894, fact893, fact897, fact899, fact901, fact903, fact865, fact867, fact869, fact871, fact873, fact875, fact911, fact913, fact915, fact917, fact919, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact851) (dec_true fact853) (dec_false fact888) (dec_false fact890) (dec_true fact857) (dec_true fact894) (dec_true fact893) (dec_false fact897) (dec_false fact899) (dec_false fact901) (dec_false fact903) (dec_false fact865) (dec_true fact867) (dec_false fact869) (dec_false fact871) (dec_false fact873) (dec_false fact875) (dec_false fact911) (dec_false fact913) (dec_false fact915) (dec_false fact917) (dec_false fact919) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact884, realises522⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_true fact928) (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact946, realises589⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact957, fact958, fact960, fact967, fact969, fact973, fact975, fact978, fact980, fact986, fact987, fact991, fact992, fact993, fact995, fact997, fact1002, fact1005, fact1007, fact1008, fact1009, fact1010, fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact957) (dec_true fact958) (dec_true fact960) (dec_false fact967) (dec_true fact969) (dec_true fact973) (dec_true fact975) (dec_false fact978) (dec_false fact980) (dec_false fact986) (dec_false fact987) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact995) (dec_true fact997) (dec_false fact1002) (dec_false fact1005) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1014, realises590⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1038, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1062, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_true fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1086, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_true fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1110, realises604⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1111) (dec_true fact1112) (dec_true fact1113) (dec_false fact1114) (dec_true fact1115) (dec_true fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1135, realises605⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1159, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1160, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1160) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1184, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1185, fact1186, fact1187, fact1188, fact1189, fact1192, fact1193, fact1194, fact1196, fact1198, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1210, fact1212, fact1214, fact1215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_true fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1196) (dec_false fact1198) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1210) (dec_false fact1212) (dec_false fact1214) (dec_true fact1215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1216, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact815, fact818, fact1217, fact1218, fact822, fact1191, fact1190, fact1219, fact1195, fact1197, fact1199, fact830, fact832, fact834, fact836, fact838, fact840, fact1220, fact1221, fact1209, fact1211, fact1213, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact815) (dec_false fact818) (dec_false fact1217) (dec_false fact1218) (dec_true fact822) (dec_true fact1191) (dec_true fact1190) (dec_false fact1219) (dec_false fact1195) (dec_false fact1197) (dec_false fact1199) (dec_false fact830) (dec_true fact832) (dec_false fact834) (dec_false fact836) (dec_false fact838) (dec_false fact840) (dec_false fact1220) (dec_false fact1221) (dec_true fact1209) (dec_false fact1211) (dec_false fact1213) (dec_true fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact849, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1222) (dec_true fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1245, realises692⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249) (dec_true fact1250) (dec_true fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1269, realises712⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1293, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1317, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_true fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1341, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared00.fact370, Shared00.fact364, Shared00.fact367, Shared00.fact372, Shared00.fact365, Shared00.fact373, Shared00.fact369, fact567, fact569, fact572, fact571, fact577, Shared00.fact361, fact576, fact581, Shared00.fact360, fact586, Shared00.fact374, fact591, Shared00.fact363, Shared00.fact366, Shared00.fact368, Shared00.fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared00.fact370) (dec_true Shared00.fact364) (dec_false Shared00.fact367) (dec_false Shared00.fact372) (dec_true Shared00.fact365) (dec_true Shared00.fact373) (dec_true Shared00.fact369) (dec_false fact567) (dec_false fact569) (dec_false fact572) (dec_false fact571) (dec_false fact577) (dec_true Shared00.fact361) (dec_false fact576) (dec_false fact581) (dec_true Shared00.fact360) (dec_false fact586) (dec_false Shared00.fact374) (dec_false fact591) (dec_true Shared00.fact363) (dec_false Shared00.fact366) (dec_false Shared00.fact368) (dec_true Shared00.fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared00.fact371, realises724⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact956, fact955, fact959, fact966, fact968, fact972, fact974, fact977, fact979, fact985, fact984, fact990, fact1123, fact989, fact994, fact996, fact1001, fact1004, fact1006, fact981, fact976, fact983, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact956) (dec_true fact955) (dec_true fact959) (dec_false fact966) (dec_true fact968) (dec_true fact972) (dec_true fact974) (dec_false fact977) (dec_false fact979) (dec_false fact985) (dec_false fact984) (dec_false fact990) (dec_true fact1123) (dec_false fact989) (dec_false fact994) (dec_true fact996) (dec_false fact1001) (dec_false fact1004) (dec_false fact1006) (dec_true fact981) (dec_false fact976) (dec_false fact983) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact1013, realises725⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1343, fact1345, fact1347, fact1349, fact1351, fact1353, fact1355, fact1357, fact1359, fact1361, fact1362, fact1364, fact1366, fact1368, fact1370, fact1372, fact1374, fact1376, fact1378, fact1380, fact1382, fact1384, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1343) (dec_false fact1345) (dec_false fact1347) (dec_false fact1349) (dec_false fact1351) (dec_false fact1353) (dec_false fact1355) (dec_false fact1357) (dec_true fact1359) (dec_false fact1361) (dec_false fact1362) (dec_true fact1364) (dec_true fact1366) (dec_true fact1368) (dec_false fact1370) (dec_false fact1372) (dec_false fact1374) (dec_false fact1376) (dec_false fact1378) (dec_false fact1380) (dec_true fact1382) (dec_false fact1384) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1388, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1342, fact1344, fact1346, fact1348, fact1350, fact1352, fact1354, fact1356, fact1358, fact1360, fact1389, fact1363, fact1365, fact1367, fact1369, fact1371, fact1373, fact1375, fact1377, fact1379, fact1381, fact1383, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1342) (dec_false fact1344) (dec_false fact1346) (dec_false fact1348) (dec_false fact1350) (dec_false fact1352) (dec_false fact1354) (dec_false fact1356) (dec_true fact1358) (dec_false fact1360) (dec_true fact1389) (dec_true fact1363) (dec_true fact1365) (dec_true fact1367) (dec_false fact1369) (dec_false fact1371) (dec_false fact1373) (dec_false fact1375) (dec_false fact1377) (dec_false fact1379) (dec_true fact1381) (dec_false fact1383) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1387, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_true fact1412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1413, realises802⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_true fact1436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1437, realises826⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_true fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_true fact1460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1461, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_false fact1476) (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1485, realises847⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1489, fact1494, fact1500, fact1498, fact1501, fact1505, fact1504, fact1488, fact1506, fact1502, fact1503, fact1508, fact1511, fact1507, fact1512, fact1513, fact1514, fact1519, fact1496, fact1492, fact1495, fact1520, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1489) (dec_false fact1494) (dec_false fact1500) (dec_false fact1498) (dec_true fact1501) (dec_true fact1505) (dec_true fact1504) (dec_true fact1488) (dec_true fact1506) (dec_true fact1502) (dec_true fact1503) (dec_true fact1508) (dec_false fact1511) (dec_true fact1507) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1519) (dec_false fact1496) (dec_false fact1492) (dec_true fact1495) (dec_false fact1520) (dec_true fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1487, realises862⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1522, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1522) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1546, realises906⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1570, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared01.fact383, Shared01.fact386, Shared01.fact359, Shared01.fact358, Shared01.fact369, Shared01.fact387, Shared01.fact382, Shared01.fact341, Shared01.fact379, Shared01.fact348, Shared01.fact357, Shared01.fact364, Shared01.fact361, Shared01.fact375, Shared01.fact362, Shared01.fact360, Shared01.fact377, Shared01.fact388, Shared01.fact371, Shared01.fact367, Shared01.fact374, Shared01.fact380, Shared01.fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared01.fact383) (dec_true Shared01.fact386) (dec_true Shared01.fact359) (dec_true Shared01.fact358) (dec_true Shared01.fact369) (dec_true Shared01.fact387) (dec_true Shared01.fact382) (dec_false Shared01.fact341) (dec_false Shared01.fact379) (dec_false Shared01.fact348) (dec_false Shared01.fact357) (dec_true Shared01.fact364) (dec_false Shared01.fact361) (dec_true Shared01.fact375) (dec_false Shared01.fact362) (dec_true Shared01.fact360) (dec_false Shared01.fact377) (dec_false Shared01.fact388) (dec_false Shared01.fact371) (dec_false Shared01.fact367) (dec_true Shared01.fact374) (dec_true Shared01.fact380) (dec_true Shared01.fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared01.fact385, realises972⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1594, realises983⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1596, fact1598, fact1599, fact1600, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1616, fact1619, fact1622, fact1624, fact1628, fact1631, fact1632, fact1633, fact1637, fact1638, fact1639, fact1640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false fact1596) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_true fact1616) (dec_false fact1619) (dec_true fact1622) (dec_false fact1624) (dec_true fact1628) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1644, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1670, fact1675, fact1676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_true fact1656) (dec_false fact1657) (dec_true fact1658) (dec_false fact1659) (dec_true fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_true fact1664) (dec_true fact1670) (dec_true fact1675) (dec_false fact1676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1677, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1692, fact1693, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1692) (dec_false fact1693) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1711, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_false fact1726) (dec_true fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_true fact1731) (dec_true fact1732) (dec_true fact1733) (dec_true fact1734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1735, realises1132⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_true fact1747) (dec_false fact1748) (dec_true fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_true fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1759, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_true fact1771) (dec_false fact1772) (dec_true fact1773) (dec_false fact1774) (dec_true fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_true fact1779) (dec_false fact1780) (dec_false fact1781) (dec_true fact1782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1783, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_true fact1795) (dec_true fact1796) (dec_true fact1797) (dec_false fact1798) (dec_true fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_true fact1803) (dec_false fact1804) (dec_false fact1805) (dec_true fact1806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1807, realises1147⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
