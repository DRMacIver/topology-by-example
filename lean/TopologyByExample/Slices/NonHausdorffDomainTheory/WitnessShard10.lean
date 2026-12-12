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
private noncomputable abbrev sp7 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp8 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp9 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp10 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp13 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp14 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp17 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp18 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp20 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp21 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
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
private noncomputable abbrev sp58 := (OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp59 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp60 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp63 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp66 := OnePoint TopologyByExample.SequentialFan
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp68 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp69 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : T1Space (OnePoint ℚ) :=
  propLogic20 _ _ Shared02.fact1275 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
private theorem fact2 : TopologyByExample.TDSpace (sp36) :=
  propLogic72 _ _ _ fact1 Shared00.fact1126 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T1Space (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1129 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1118 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic84 _ _ _ Shared02.fact1253 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
private theorem fact6 : ¬(T2Space (sp36)) :=
  propLogic39 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1111 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1132 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1125 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact11 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic39 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic7 _ _ _ fact1 fact11 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic39 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
private theorem fact16 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic18 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact17 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic5 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
private theorem fact18 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic39 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic39 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic118 _ _ _ _ Shared02.fact1264 («conditional_rule.one-point-compactification-core-compact» (X := (ℚ)))
private theorem fact22 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact23 : CompactSpace (OnePoint ℚ) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
private theorem fact24 : CompactSpace (sp36) :=
  propLogic72 _ _ _ fact23 Shared00.fact1101 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic117 _ _ _ _ _ _ _ _ _ _ Shared02.fact1257 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact26 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact28 : ¬(PrespectralSpace (sp36)) :=
  propLogic39 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1099 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic16 _ _ Shared02.fact1288 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℚ)))
private theorem fact31 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic39 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic82 _ _ _ _ Shared02.fact1275 Shared02.fact1253 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
private theorem fact33 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic18 _ _ fact32 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
private theorem fact34 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic39 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(Finite (OnePoint ℚ)) :=
  propLogic15 _ _ Shared00.fact1203 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
private theorem fact36 : ¬(Finite (sp36)) :=
  propLogic39 _ _ _ fact35 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(Countable (sp36)) :=
  propLogic37 _ _ _ Shared00.fact1110 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(FirstCountableTopology (sp36)) :=
  propLogic39 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(SecondCountableTopology (sp36)) :=
  propLogic39 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ Shared00.fact1163 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact41 : ¬(BaireSpace (sp36)) :=
  propLogic39 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : T0Space (OnePoint ℚ) :=
  propLogic20 _ _ Shared02.fact1300 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
private theorem fact43 : T0Space (sp36) :=
  propLogic72 _ _ _ fact42 Shared00.fact1128 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : TopologyByExample.TDSpace (sp34) :=
  propLogic32 _ _ _ fact1 Shared02.fact599 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact45 : ¬(T1Space (sp34)) :=
  propLogic30 _ _ _ Shared02.fact601 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact596 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : ¬(T2Space (sp34)) :=
  propLogic27 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
private theorem fact49 : TopologyByExample.DSpace (sp34) :=
  propLogic32 _ _ _ fact48 Shared02.fact593 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact50 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact604 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact51 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact598 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact52 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic27 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact53 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic27 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact54 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic27 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact55 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic27 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact56 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic27 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact57 : CompactSpace (sp34) :=
  propLogic32 _ _ _ fact23 Shared02.fact586 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact58 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic27 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact59 : ¬(PrespectralSpace (sp34)) :=
  propLogic27 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact60 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact585 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact61 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic27 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic27 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact63 : ¬(Finite (sp34)) :=
  propLogic27 _ _ _ fact35 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact64 : ¬(Countable (sp34)) :=
  propLogic30 _ _ _ Shared02.fact592 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact65 : ¬(FirstCountableTopology (sp34)) :=
  propLogic27 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact66 : ¬(SecondCountableTopology (sp34)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact67 : ¬(BaireSpace (sp34)) :=
  propLogic27 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact68 : T0Space (sp34) :=
  propLogic32 _ _ _ fact42 Shared02.fact600 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact69 : TopologyByExample.TDSpace (sp37) :=
  propLogic32 _ _ _ fact1 Shared03.fact1275 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : T1Space (sp37) :=
  propLogic32 _ _ _ fact0 Shared02.fact580 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic30 _ _ _ Shared02.fact576 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(T2Space (sp37)) :=
  propLogic27 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact73 : TopologyByExample.DSpace (sp37) :=
  propLogic32 _ _ _ fact48 Shared03.fact1257 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact74 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact1281 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact75 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact1272 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic27 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic27 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic27 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic27 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic27 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : CompactSpace (sp37) :=
  propLogic32 _ _ _ fact23 Shared02.fact572 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic27 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(PrespectralSpace (sp37)) :=
  propLogic27 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic30 _ _ _ Shared03.fact1239 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic27 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic27 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : ¬(Finite (sp37)) :=
  propLogic27 _ _ _ fact35 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact88 : ¬(Countable (sp37)) :=
  propLogic30 _ _ _ Shared02.fact574 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact89 : ¬(FirstCountableTopology (sp37)) :=
  propLogic27 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact90 : ¬(SecondCountableTopology (sp37)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact91 : ¬(BaireSpace (sp37)) :=
  propLogic27 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact92 : T0Space (sp37) :=
  propLogic32 _ _ _ fact42 Shared03.fact1279 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic27 _ _ _ Shared03.fact1065 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact94 : ¬(T1Space (sp23)) :=
  propLogic27 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty (OnePoint ℚ) := by
  have h189 : Nonempty (OnePoint ℚ) := inferInstance
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h191 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h191
private theorem fact97 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h190 : Nonempty (OnePoint ℚ) := condition95
  have _h192 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic70 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic30 _ _ _ fact97 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact99 : ¬(T2Space (sp55)) :=
  have _h197 : Nonempty (OnePoint ℚ) := condition95
  have _h198 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact100 : ¬(T2Space (sp23)) :=
  propLogic30 _ _ _ fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact101 : TopologyByExample.DSpace (sp55) :=
  propLogic6 _ _ _ fact48 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact102 : TopologyByExample.DSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact1060 fact101 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact103 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ Shared02.fact1262 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact104 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic6 _ _ _ fact103 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact1059 fact104 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact106 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ Shared02.fact1262 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact107 : TopologyByExample.SoberSpace (sp55) :=
  propLogic6 _ _ _ fact106 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact108 : TopologyByExample.SoberSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact1058 fact107 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact109 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h219 : Nonempty (OnePoint ℚ) := condition95
  have _h220 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact110 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic30 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact111 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h225 : Nonempty (OnePoint ℚ) := condition95
  have _h226 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic55 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic30 _ _ _ fact111 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h231 : Nonempty (OnePoint ℚ) := condition95
  have _h232 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact114 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic30 _ _ _ fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h237 : Nonempty (OnePoint ℚ) := condition95
  have _h238 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic30 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h243 : Nonempty (OnePoint ℚ) := condition95
  have _h244 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic29 _ _ _ fact21 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact118 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic30 _ _ _ fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact119 : CompactSpace (sp55) :=
  propLogic6 _ _ _ fact23 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact120 : CompactSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact1052 fact119 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact121 : ¬(LocallyCompactSpace (sp55)) :=
  have _h253 : Nonempty (OnePoint ℚ) := condition95
  have _h254 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic57 _ _ _ fact25 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact122 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic30 _ _ _ fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact123 : ¬(PrespectralSpace (sp55)) :=
  have _h259 : Nonempty (OnePoint ℚ) := condition95
  have _h260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic29 _ _ _ fact27 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact124 : ¬(PrespectralSpace (sp23)) :=
  propLogic30 _ _ _ fact123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h265 : Nonempty (OnePoint ℚ) := condition95
  have _h266 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic54 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact126 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic30 _ _ _ fact125 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact127 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h271 : Nonempty (OnePoint ℚ) := condition95
  have _h272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact128 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic30 _ _ _ fact127 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact129 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h277 : Nonempty (OnePoint ℚ) := condition95
  have _h278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic30 _ _ _ fact129 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact131 : ¬(Finite (sp55)) :=
  have _h283 : Nonempty (OnePoint ℚ) := condition95
  have _h284 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact132 : ¬(Finite (sp23)) :=
  propLogic30 _ _ _ fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact133 : ¬(Countable (sp55)) :=
  have _h289 : Nonempty (OnePoint ℚ) := condition95
  have _h290 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact134 : ¬(Countable (sp23)) :=
  propLogic30 _ _ _ fact133 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact135 : ¬(FirstCountableTopology (sp55)) :=
  have _h295 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic16 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact136 : ¬(FirstCountableTopology (sp23)) :=
  propLogic30 _ _ _ fact135 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact137 : ¬(SecondCountableTopology (sp55)) :=
  have _h300 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic16 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact138 : ¬(SecondCountableTopology (sp23)) :=
  propLogic30 _ _ _ fact137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact139 : ¬(BaireSpace (sp55)) :=
  have _h305 : Nonempty (OnePoint ℚ) := condition95
  have _h306 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic53 _ _ _ _ _ _ _ fact40 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact140 : ¬(BaireSpace (sp23)) :=
  propLogic30 _ _ _ fact139 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact141 : T0Space (sp55) :=
  propLogic6 _ _ _ fact42 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact142 : T0Space (sp23) :=
  propLogic32 _ _ _ Shared03.fact1057 fact141 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp55)))
private theorem fact143 : TopologyByExample.TDSpace (sp55) :=
  propLogic6 _ _ _ fact1 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact144 : TopologyByExample.TDSpace (sp29) :=
  propLogic33 _ _ fact143 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition145 : Nonempty (sp55) := by
  have h319 : Nonempty (OnePoint ℚ) := condition95
  let : Nonempty (OnePoint ℚ) := h319
  have h320 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h320
  have h318 : Nonempty (sp55) := inferInstance
  exact h318
private theorem fact146 : ¬(T1Space (sp29)) :=
  have _h321 : Nonempty (sp55) := condition145
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact147 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h324 : Nonempty (sp55) := condition145
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact148 : ¬(T2Space (sp29)) :=
  have _h327 : Nonempty (sp55) := condition145
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact149 : TopologyByExample.DSpace (sp29) :=
  propLogic33 _ _ fact101 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact150 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic33 _ _ fact104 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact151 : TopologyByExample.SoberSpace (sp29) :=
  propLogic33 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact152 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ fact109 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact153 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic31 _ _ fact111 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact154 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ fact113 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact155 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ fact115 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact156 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ fact117 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact157 : CompactSpace (sp29) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact158 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ fact121 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact159 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ fact123 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact160 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic31 _ _ fact125 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact161 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ fact127 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h356 : Nonempty (sp55) := condition145
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact163 : ¬(Finite (sp29)) :=
  propLogic31 _ _ fact131 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact164 : ¬(Countable (sp29)) :=
  propLogic31 _ _ fact133 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact165 : ¬(FirstCountableTopology (sp29)) :=
  propLogic31 _ _ fact135 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact166 : ¬(SecondCountableTopology (sp29)) :=
  propLogic31 _ _ fact137 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact167 : ¬(BaireSpace (sp29)) :=
  propLogic31 _ _ fact139 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact168 : T0Space (sp29) :=
  propLogic33 _ _ fact141 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact169 : T1Space (sp55) :=
  propLogic6 _ _ _ fact0 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact170 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic30 _ _ _ Shared02.fact671 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact171 : ¬(T2Space (sp22)) :=
  propLogic30 _ _ _ Shared02.fact697 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact172 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic30 _ _ _ Shared02.fact698 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact173 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic30 _ _ _ Shared02.fact680 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact174 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1225 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1268 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact176 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1233 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact177 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1237 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact178 : ¬(CompactSpace (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact179 : LocallyCompactSpace (sp22) :=
  propLogic32 _ _ _ Shared01.fact627 Shared02.fact672 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact180 : ¬(PrespectralSpace (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact181 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic30 _ _ _ Shared02.fact648 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact182 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1265 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact183 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic27 _ _ _ Shared01.fact640 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact184 : ¬(Finite (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1260 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact185 : ¬(Countable (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact186 : ¬(FirstCountableTopology (sp22)) :=
  propLogic30 _ _ _ Shared02.fact668 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact187 : ¬(SecondCountableTopology (sp22)) :=
  propLogic30 _ _ _ Shared02.fact678 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact188 : ¬(BaireSpace (sp22)) :=
  propLogic30 _ _ _ Shared02.fact645 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact189 : TopologyByExample.TDSpace (sp19) :=
  propLogic56 _ _ _ Shared01.fact410 Shared03.fact517 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact190 : TopologyByExample.TDSpace (sp13) :=
  propLogic32 _ _ _ Shared03.fact1274 fact189 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact191 : T1Space (sp19) :=
  propLogic56 _ _ _ Shared01.fact400 Shared03.fact455 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact192 : T1Space (sp13) :=
  propLogic32 _ _ _ Shared01.fact638 fact191 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact193 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic29 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact194 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic30 _ _ _ fact193 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact195 : ¬(T2Space (sp19)) :=
  propLogic34 _ _ _ Shared00.fact502 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact196 : ¬(T2Space (sp13)) :=
  propLogic30 _ _ _ fact195 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact197 : TopologyByExample.DSpace (sp19) :=
  propLogic56 _ _ _ Shared01.fact401 Shared03.fact492 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact198 : TopologyByExample.DSpace (sp13) :=
  propLogic32 _ _ _ Shared03.fact1256 fact197 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact199 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic56 _ _ _ Shared01.fact414 Shared03.fact488 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact200 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic32 _ _ _ Shared01.fact639 fact199 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact201 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact514 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact202 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic30 _ _ _ fact201 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact203 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1225 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact204 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1268 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact205 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1233 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact206 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1237 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact207 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact489 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact208 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic30 _ _ _ fact207 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact209 : ¬(CompactSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact210 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact460 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact211 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic30 _ _ _ fact210 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact212 : ¬(PrespectralSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact213 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic56 _ _ _ Shared01.fact390 Shared03.fact478 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact214 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic32 _ _ _ Shared01.fact612 fact213 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1265 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic27 _ _ _ Shared01.fact640 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact217 : ¬(Finite (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1260 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact218 : ¬(Countable (sp13)) :=
  propLogic27 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact219 : ¬(FirstCountableTopology (sp19)) :=
  propLogic34 _ _ _ Shared03.fact498 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact220 : ¬(FirstCountableTopology (sp13)) :=
  propLogic30 _ _ _ fact219 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact221 : ¬(SecondCountableTopology (sp19)) :=
  propLogic34 _ _ _ Shared03.fact520 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact222 : ¬(SecondCountableTopology (sp13)) :=
  propLogic30 _ _ _ fact221 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact223 : ¬(BaireSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact473 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact224 : ¬(BaireSpace (sp13)) :=
  propLogic30 _ _ _ fact223 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact225 : T0Space (sp19) :=
  propLogic56 _ _ _ Shared01.fact412 Shared03.fact513 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact226 : T0Space (sp13) :=
  propLogic32 _ _ _ Shared03.fact1278 fact225 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact227 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared03.fact1274 fact1 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact228 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared01.fact638 fact0 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact229 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared02.fact1262 Shared02.fact1283 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact230 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared01.fact611 fact229 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact231 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact232 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared03.fact1256 fact48 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact233 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared01.fact639 fact103 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact234 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared01.fact634 fact106 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact235 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact236 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact237 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact238 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact239 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact240 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic39 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact241 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact242 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact243 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ Shared02.fact1262 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact244 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared01.fact612 fact243 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact245 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact246 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact247 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact35 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact248 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic39 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact249 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact250 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact251 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact40 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact252 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared03.fact1278 fact42 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact253 : TopologyByExample.TDSpace (sp47) :=
  propLogic56 _ _ _ fact1 Shared02.fact233 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact254 : ¬(T1Space (sp47)) :=
  propLogic34 _ _ _ Shared03.fact717 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact255 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact707 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact256 : ¬(T2Space (sp47)) :=
  propLogic34 _ _ _ Shared03.fact719 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact257 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact698 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact258 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact706 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact713 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact260 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic29 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact700 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic29 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic29 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact264 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic29 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact265 : CompactSpace (sp47) :=
  propLogic56 _ _ _ fact23 Shared03.fact688 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact266 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic29 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact267 : ¬(PrespectralSpace (sp47)) :=
  propLogic29 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact268 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic56 _ _ _ fact243 Shared02.fact212 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact269 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic29 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact270 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic34 _ _ _ Shared03.fact727 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact271 : ¬(Finite (sp47)) :=
  propLogic34 _ _ _ Shared03.fact701 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact272 : ¬(Countable (sp47)) :=
  propLogic34 _ _ _ Shared03.fact696 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact273 : ¬(FirstCountableTopology (sp47)) :=
  propLogic29 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact274 : ¬(SecondCountableTopology (sp47)) :=
  propLogic34 _ _ _ Shared03.fact711 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact275 : ¬(BaireSpace (sp47)) :=
  propLogic29 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact276 : T0Space (sp47) :=
  propLogic56 _ _ _ fact42 Shared03.fact705 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact277 : TopologyByExample.TDSpace (sp70) :=
  propLogic72 _ _ _ fact1 Shared03.fact829 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact278 : T1Space (sp70) :=
  propLogic72 _ _ _ fact0 Shared03.fact797 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact279 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic37 _ _ _ Shared03.fact826 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact280 : ¬(T2Space (sp70)) :=
  propLogic37 _ _ _ Shared03.fact839 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact281 : TopologyByExample.DSpace (sp70) :=
  propLogic72 _ _ _ fact48 Shared03.fact798 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact282 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic37 _ _ _ Shared03.fact799 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact283 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic37 _ _ _ Shared03.fact800 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact284 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic37 _ _ _ Shared03.fact794 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact285 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic37 _ _ _ Shared03.fact830 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact286 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic37 _ _ _ Shared03.fact802 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact287 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic37 _ _ _ Shared03.fact801 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact288 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact289 : CompactSpace (sp70) :=
  propLogic72 _ _ _ fact23 Shared03.fact810 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact290 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact291 : ¬(PrespectralSpace (sp70)) :=
  propLogic39 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact292 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic72 _ _ _ fact243 Shared00.fact344 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic39 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic37 _ _ _ Shared03.fact843 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact295 : ¬(Finite (sp70)) :=
  propLogic37 _ _ _ Shared03.fact823 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact296 : ¬(Countable (sp70)) :=
  propLogic37 _ _ _ Shared03.fact819 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact297 : ¬(FirstCountableTopology (sp70)) :=
  propLogic37 _ _ _ Shared03.fact793 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact298 : ¬(SecondCountableTopology (sp70)) :=
  propLogic37 _ _ _ Shared03.fact822 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact299 : ¬(BaireSpace (sp70)) :=
  propLogic39 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact300 : T0Space (sp70) :=
  propLogic72 _ _ _ fact42 Shared03.fact835 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact301 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic39 _ _ _ Shared03.fact1065 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact302 : ¬(T1Space (sp61)) :=
  propLogic39 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic39 _ _ _ Shared03.fact1062 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact304 : ¬(T2Space (sp61)) :=
  propLogic37 _ _ _ fact5 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact305 : TopologyByExample.DSpace (sp61) :=
  propLogic72 _ _ _ Shared03.fact1060 fact48 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact306 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic72 _ _ _ Shared03.fact1059 fact103 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact307 : TopologyByExample.SoberSpace (sp61) :=
  propLogic72 _ _ _ Shared03.fact1058 fact106 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact308 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic37 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic37 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic37 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic37 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact312 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic37 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact313 : CompactSpace (sp61) :=
  propLogic72 _ _ _ Shared03.fact1052 fact23 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact314 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic37 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact315 : ¬(PrespectralSpace (sp61)) :=
  propLogic37 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact316 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic72 _ _ _ Shared03.fact1051 fact243 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic37 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic37 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact319 : ¬(Finite (sp61)) :=
  propLogic37 _ _ _ fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact320 : ¬(Countable (sp61)) :=
  propLogic39 _ _ _ Shared03.fact1056 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact321 : ¬(FirstCountableTopology (sp61)) :=
  propLogic37 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact322 : ¬(SecondCountableTopology (sp61)) :=
  propLogic37 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact323 : ¬(BaireSpace (sp61)) :=
  propLogic37 _ _ _ fact40 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact324 : T0Space (sp61) :=
  propLogic72 _ _ _ Shared03.fact1057 fact42 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact325 : TopologyByExample.TDSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact1274 Shared00.fact549 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact326 : ¬(T1Space (sp27)) :=
  propLogic37 _ _ _ Shared00.fact551 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact327 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact543 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact328 : ¬(T2Space (sp27)) :=
  propLogic37 _ _ _ Shared00.fact552 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact329 : TopologyByExample.DSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact1256 Shared00.fact540 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact330 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact553 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact331 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact547 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact332 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic37 _ _ _ Shared00.fact530 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact333 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact545 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact334 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact531 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact335 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact534 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact336 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact1248 Shared00.fact538 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact337 : ¬(CompactSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact338 : LocallyCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared01.fact627 Shared00.fact544 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact339 : ¬(PrespectralSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact340 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic72 _ _ _ Shared01.fact612 Shared00.fact536 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact341 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact1265 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact342 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact554 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact343 : ¬(Finite (sp27)) :=
  propLogic37 _ _ _ Shared00.fact541 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact344 : ¬(Countable (sp27)) :=
  propLogic39 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact345 : ¬(FirstCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared00.fact542 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact346 : ¬(SecondCountableTopology (sp27)) :=
  propLogic37 _ _ _ Shared00.fact546 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact347 : ¬(BaireSpace (sp27)) :=
  propLogic37 _ _ _ Shared00.fact533 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact348 : T0Space (sp27) :=
  propLogic72 _ _ _ Shared03.fact1278 Shared00.fact550 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact349 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact1274 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact350 : T1Space (sp54) :=
  propLogic72 _ _ _ Shared01.fact638 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact352 : ¬(T2Space (sp54)) :=
  propLogic37 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact353 : TopologyByExample.DSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact1256 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic37 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact357 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact358 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact359 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact360 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact1248 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact361 : ¬(CompactSpace (sp54)) :=
  propLogic39 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact362 : LocallyCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared01.fact627 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact363 : ¬(PrespectralSpace (sp54)) :=
  propLogic39 _ _ _ Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact364 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared01.fact612 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic39 _ _ _ Shared03.fact1265 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact367 : ¬(Finite (sp54)) :=
  propLogic37 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact368 : ¬(Countable (sp54)) :=
  propLogic39 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact369 : ¬(FirstCountableTopology (sp54)) :=
  propLogic37 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact370 : ¬(SecondCountableTopology (sp54)) :=
  propLogic37 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact371 : ¬(BaireSpace (sp54)) :=
  propLogic37 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact372 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared03.fact1278 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact373 : TopologyByExample.TDSpace (sp28) :=
  propLogic33 _ _ fact349 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition374 : Nonempty ℝ := by
  have h783 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition375 : Nonempty (ℝ × ℝ) := by
  have h784 : Nonempty ℝ := condition374
  let : Nonempty ℝ := h784
  have h785 : Nonempty ℝ := condition374
  let : Nonempty ℝ := h785
  have h782 : Nonempty (ℝ × ℝ) := inferInstance
  exact h782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition376 : Nonempty (sp54) := by
  have h786 : Nonempty (ℝ × ℝ) := condition375
  let : Nonempty (ℝ × ℝ) := h786
  have h781 : Nonempty (sp54) := inferInstance
  exact h781
private theorem fact377 : ¬(T1Space (sp28)) :=
  have _h787 : Nonempty (sp54) := condition376
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact378 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h790 : Nonempty (sp54) := condition376
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact379 : ¬(T2Space (sp28)) :=
  have _h793 : Nonempty (sp54) := condition376
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact380 : TopologyByExample.DSpace (sp28) :=
  propLogic33 _ _ fact353 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact381 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic31 _ _ fact354 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact382 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic31 _ _ fact355 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact383 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic31 _ _ fact356 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact384 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic31 _ _ fact357 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact385 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic31 _ _ fact358 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact386 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic31 _ _ fact359 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact387 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic33 _ _ fact360 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact388 : CompactSpace (sp28) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact389 : LocallyCompactSpace (sp28) :=
  propLogic33 _ _ fact362 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact390 : ¬(PrespectralSpace (sp28)) :=
  propLogic31 _ _ fact363 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact391 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic33 _ _ fact364 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact392 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic31 _ _ fact365 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact393 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h822 : Nonempty (sp54) := condition376
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact394 : ¬(Finite (sp28)) :=
  propLogic31 _ _ fact367 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact395 : ¬(Countable (sp28)) :=
  propLogic31 _ _ fact368 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact396 : ¬(FirstCountableTopology (sp28)) :=
  propLogic31 _ _ fact369 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact397 : ¬(SecondCountableTopology (sp28)) :=
  propLogic31 _ _ fact370 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact398 : ¬(BaireSpace (sp28)) :=
  propLogic31 _ _ fact371 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact399 : T0Space (sp28) :=
  propLogic33 _ _ fact372 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact400 : TopologyByExample.TDSpace (sp30) :=
  propLogic72 _ _ _ fact1 Shared03.fact1019 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(T1Space (sp30)) :=
  propLogic37 _ _ _ Shared03.fact1022 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact1011 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact403 : ¬(T2Space (sp30)) :=
  propLogic39 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact1006 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact1025 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact1018 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic39 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic39 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic39 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic39 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : CompactSpace (sp30) :=
  propLogic72 _ _ _ fact23 Shared03.fact996 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(PrespectralSpace (sp30)) :=
  propLogic39 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic37 _ _ _ Shared03.fact994 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic39 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic39 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(Finite (sp30)) :=
  propLogic39 _ _ _ fact35 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : Countable (sp30) :=
  propLogic72 _ _ _ fact15 Shared03.fact1005 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(FirstCountableTopology (sp30)) :=
  propLogic39 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(SecondCountableTopology (sp30)) :=
  propLogic39 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(BaireSpace (sp30)) :=
  propLogic39 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : T0Space (sp30) :=
  propLogic72 _ _ _ fact42 Shared03.fact1021 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : TopologyByExample.TDSpace (sp33) :=
  propLogic32 _ _ _ fact1 Shared01.fact792 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact425 : ¬(T1Space (sp33)) :=
  propLogic30 _ _ _ Shared01.fact795 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact783 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact427 : ¬(T2Space (sp33)) :=
  propLogic27 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact428 : TopologyByExample.DSpace (sp33) :=
  propLogic32 _ _ _ fact48 Shared01.fact779 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact429 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact797 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact430 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact790 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact431 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic27 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic27 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact433 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic27 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact434 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic27 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact435 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic27 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact436 : CompactSpace (sp33) :=
  propLogic32 _ _ _ fact23 Shared01.fact775 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact437 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic27 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact438 : ¬(PrespectralSpace (sp33)) :=
  propLogic27 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact439 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic30 _ _ _ Shared01.fact773 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact440 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic27 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact441 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic27 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact442 : ¬(Finite (sp33)) :=
  propLogic27 _ _ _ fact35 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact443 : Countable (sp33) :=
  propLogic32 _ _ _ fact15 Shared01.fact777 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact444 : ¬(FirstCountableTopology (sp33)) :=
  propLogic27 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact445 : ¬(SecondCountableTopology (sp33)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact446 : ¬(BaireSpace (sp33)) :=
  propLogic27 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact447 : T0Space (sp33) :=
  propLogic32 _ _ _ fact42 Shared01.fact793 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact448 : TopologyByExample.TDSpace (sp20) :=
  propLogic72 _ _ _ fact1 Shared02.fact834 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact449 : T1Space (sp20) :=
  propLogic72 _ _ _ fact0 Shared02.fact837 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact450 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic37 _ _ _ Shared02.fact826 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact451 : ¬(T2Space (sp20)) :=
  propLogic39 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact452 : TopologyByExample.DSpace (sp20) :=
  propLogic72 _ _ _ fact48 Shared02.fact823 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact453 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic37 _ _ _ Shared02.fact839 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact454 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic37 _ _ _ Shared02.fact832 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact455 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic39 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact456 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic39 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact457 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic39 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact458 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic39 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact459 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact460 : CompactSpace (sp20) :=
  propLogic72 _ _ _ fact23 Shared02.fact811 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact461 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact462 : ¬(PrespectralSpace (sp20)) :=
  propLogic39 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact463 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic37 _ _ _ Shared02.fact809 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact464 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic39 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact465 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic39 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact466 : ¬(Finite (sp20)) :=
  propLogic39 _ _ _ fact35 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact467 : Countable (sp20) :=
  propLogic72 _ _ _ fact15 Shared02.fact820 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact468 : ¬(FirstCountableTopology (sp20)) :=
  propLogic39 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact469 : ¬(SecondCountableTopology (sp20)) :=
  propLogic39 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact470 : ¬(BaireSpace (sp20)) :=
  propLogic39 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact471 : T0Space (sp20) :=
  propLogic72 _ _ _ fact42 Shared02.fact836 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact472 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact473 : ¬(T1Space (sp21)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact474 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact475 : ¬(T2Space (sp21)) :=
  propLogic27 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact476 : TopologyByExample.DSpace (sp50) :=
  propLogic6 _ _ _ fact48 Shared03.fact853 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact477 : TopologyByExample.DSpace (sp21) :=
  propLogic32 _ _ _ Shared03.fact400 fact476 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact478 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic6 _ _ _ fact103 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact479 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic32 _ _ _ Shared03.fact402 fact478 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact480 : TopologyByExample.SoberSpace (sp50) :=
  propLogic6 _ _ _ fact106 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact481 : TopologyByExample.SoberSpace (sp21) :=
  propLogic32 _ _ _ Shared03.fact401 fact480 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact482 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic27 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1005 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1005
private theorem fact484 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h1004 : Nonempty (OnePoint ℚ) := condition95
  have _h1006 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic35 _ _ _ _ _ fact13 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact485 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic30 _ _ _ fact484 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact486 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h1011 : Nonempty (OnePoint ℚ) := condition95
  have _h1012 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact18 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact487 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic30 _ _ _ fact486 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact488 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h1017 : Nonempty (OnePoint ℚ) := condition95
  have _h1018 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact17 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact489 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic30 _ _ _ fact488 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact490 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h1023 : Nonempty (OnePoint ℚ) := condition95
  have _h1024 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact21 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact491 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic30 _ _ _ fact490 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact492 : CompactSpace (sp50) :=
  propLogic6 _ _ _ fact23 Shared03.fact870 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact493 : CompactSpace (sp21) :=
  propLogic32 _ _ _ Shared03.fact155 fact492 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact494 : ¬(LocallyCompactSpace (sp50)) :=
  have _h1033 : Nonempty (OnePoint ℚ) := condition95
  have _h1034 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic57 _ _ _ fact25 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact495 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic30 _ _ _ fact494 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact496 : ¬(PrespectralSpace (sp50)) :=
  have _h1039 : Nonempty (OnePoint ℚ) := condition95
  have _h1040 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact27 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact497 : ¬(PrespectralSpace (sp21)) :=
  propLogic30 _ _ _ fact496 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact498 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1045 : Nonempty (OnePoint ℚ) := condition95
  have _h1046 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic54 _ _ _ _ _ Shared03.fact865 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact499 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic30 _ _ _ fact498 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1051 : Nonempty (OnePoint ℚ) := condition95
  have _h1052 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact386 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact501 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic30 _ _ _ fact500 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact502 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact503 : ¬(Finite (sp21)) :=
  propLogic27 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact504 : Countable (sp50) :=
  propLogic6 _ _ _ fact15 Shared02.fact381 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact505 : Countable (sp21) :=
  propLogic32 _ _ _ Shared03.fact177 fact504 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact506 : ¬(FirstCountableTopology (sp50)) :=
  have _h1065 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic16 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact507 : ¬(FirstCountableTopology (sp21)) :=
  propLogic30 _ _ _ fact506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact508 : ¬(SecondCountableTopology (sp50)) :=
  have _h1070 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic16 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact509 : ¬(SecondCountableTopology (sp21)) :=
  propLogic30 _ _ _ fact508 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact510 : ¬(BaireSpace (sp50)) :=
  have _h1075 : Nonempty (OnePoint ℚ) := condition95
  have _h1076 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic53 _ _ _ _ _ _ _ fact40 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact511 : ¬(BaireSpace (sp21)) :=
  propLogic30 _ _ _ fact510 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact512 : T0Space (sp50) :=
  propLogic6 _ _ _ fact42 Shared03.fact884 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact513 : T0Space (sp21) :=
  propLogic32 _ _ _ Shared03.fact219 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact514 : TopologyByExample.TDSpace (sp50) :=
  propLogic6 _ _ _ fact1 Shared02.fact390 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact515 : ¬(T1Space (sp50)) :=
  have _h1086 : Nonempty (OnePoint ℚ) := condition95
  have _h1087 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact391 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1090 : Nonempty (OnePoint ℚ) := condition95
  have _h1091 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic70 _ _ _ Shared02.fact385 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact517 : ¬(T2Space (sp50)) :=
  have _h1094 : Nonempty (OnePoint ℚ) := condition95
  have _h1095 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact392 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h1098 : Nonempty (OnePoint ℚ) := condition95
  have _h1099 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact11 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1102 : Nonempty (OnePoint ℚ) := condition95
  have _h1103 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact395 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact520 : ¬(Finite (sp50)) :=
  have _h1106 : Nonempty (OnePoint ℚ) := condition95
  have _h1107 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact383 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact521 : TopologyByExample.TDSpace (sp58) :=
  propLogic56 _ _ _ fact1 Shared03.fact987 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact522 : T1Space (sp58) :=
  propLogic56 _ _ _ fact0 Shared03.fact981 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact523 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic34 _ _ _ Shared02.fact1391 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact524 : ¬(T2Space (sp58)) :=
  propLogic29 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact525 : TopologyByExample.DSpace (sp58) :=
  propLogic56 _ _ _ fact48 Shared02.fact822 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact526 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic56 _ _ _ fact103 Shared02.fact1396 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact527 : TopologyByExample.SoberSpace (sp58) :=
  propLogic56 _ _ _ fact106 Shared02.fact1393 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact528 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic29 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact529 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic29 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact530 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic29 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact531 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic29 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact532 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic29 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact533 : CompactSpace (sp58) :=
  propLogic56 _ _ _ fact23 Shared03.fact995 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact534 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic29 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact535 : ¬(PrespectralSpace (sp58)) :=
  propLogic29 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact536 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic34 _ _ _ Shared03.fact993 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact537 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic29 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact538 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic29 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact539 : ¬(Finite (sp58)) :=
  propLogic29 _ _ _ fact35 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact540 : Countable (sp58) :=
  propLogic56 _ _ _ fact15 Shared03.fact1004 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact541 : ¬(FirstCountableTopology (sp58)) :=
  propLogic29 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact542 : ¬(SecondCountableTopology (sp58)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact543 : ¬(BaireSpace (sp58)) :=
  propLogic29 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact544 : T0Space (sp58) :=
  propLogic56 _ _ _ fact42 Shared03.fact1020 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic34 _ _ _ Shared03.fact458 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact546 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact518 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact547 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact462 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact548 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact461 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact549 : ¬(CompactSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact469 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact550 : ¬(PrespectralSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact481 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic34 _ _ _ Shared03.fact511 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact552 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic34 _ _ _ Shared00.fact504 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact553 : ¬(Finite (sp19)) :=
  propLogic34 _ _ _ Shared03.fact494 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact554 : Countable (sp19) :=
  propLogic56 _ _ _ Shared01.fact399 Shared03.fact465 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact555 : TopologyByExample.TDSpace (sp63) :=
  propLogic72 _ _ _ Shared02.fact1326 Shared01.fact410 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp68)))
private theorem fact556 : T1Space (sp63) :=
  propLogic72 _ _ _ Shared02.fact1275 Shared01.fact400 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp68)))
private theorem fact557 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic37 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp68)))
private theorem fact558 : ¬(T2Space (sp63)) :=
  propLogic37 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp68)))
private theorem fact559 : TopologyByExample.DSpace (sp63) :=
  propLogic72 _ _ _ Shared02.fact1276 Shared01.fact401 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp68)))
private theorem fact560 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic72 _ _ _ Shared00.fact1189 Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp68)))
private theorem fact561 : TopologyByExample.SoberSpace (sp63) :=
  propLogic72 _ _ _ Shared02.fact1263 Shared01.fact409 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp68)))
private theorem fact562 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic2 _ _ Shared01.fact405 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp68)))
private theorem fact563 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic37 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp68)))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic7 _ _ _ Shared01.fact410 fact562 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp68)))
private theorem fact565 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic37 _ _ _ fact564 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp68)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic5 _ _ _ Shared01.fact399 Shared01.fact408 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp68)))
private theorem fact567 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic2 _ _ fact566 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp68)))
private theorem fact568 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic37 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp68)))
private theorem fact569 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic37 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp68)))
private theorem fact570 : TopologyByExample.SoberSpace TopologyByExample.ArensFort :=
  propLogic1 _ _ Shared02.fact11 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensFort)))
private theorem fact571 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensFort) :=
  propLogic26 _ _ _ fact570 fact571 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact573 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic118 _ _ _ _ fact572 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact574 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic37 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp68)))
private theorem fact575 : ¬(CompactSpace (sp63)) :=
  propLogic39 _ _ _ Shared02.fact1254 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp68)))
private theorem fact576 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic117 _ _ _ _ _ _ _ _ _ _ fact571 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact577 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic37 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp68)))
private theorem fact578 : ¬(PrespectralSpace (sp68)) :=
  propLogic2 _ _ fact576 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp68)))
private theorem fact579 : ¬(PrespectralSpace (sp63)) :=
  propLogic37 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp68)))
private theorem fact580 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic72 _ _ _ Shared02.fact1309 Shared01.fact390 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp68)))
private theorem fact581 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic18 _ _ fact581 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic16 _ _ fact582 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact584 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic37 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp68)))
private theorem fact585 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic37 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp68)))
private theorem fact586 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic3 _ _ _ Shared02.fact12 Shared02.fact5 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact587 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic18 _ _ fact586 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact588 : ¬(Finite (sp68)) :=
  propLogic15 _ _ fact587 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact589 : ¬(Finite (sp63)) :=
  propLogic37 _ _ _ fact588 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp68)))
private theorem fact590 : Countable (sp63) :=
  propLogic72 _ _ _ Shared02.fact1293 Shared01.fact399 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp68)))
private theorem fact591 : ¬(FirstCountableTopology (sp63)) :=
  propLogic37 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp68)))
private theorem fact592 : ¬(SecondCountableTopology (sp63)) :=
  propLogic37 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp68)))
private theorem fact593 : ¬(BaireSpace (sp63)) :=
  propLogic39 _ _ _ Shared00.fact1163 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp68)))
private theorem fact594 : T0Space (sp63) :=
  propLogic72 _ _ _ Shared02.fact1300 Shared01.fact412 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp68)))
private theorem fact595 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1326 fact1 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact596 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1275 fact0 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact597 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1308 fact229 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact598 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact599 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1276 fact48 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact600 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared00.fact1189 fact103 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact601 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1263 fact106 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact602 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact603 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact604 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact605 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact606 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact607 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic39 _ _ _ Shared02.fact1254 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact608 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact609 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact610 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1309 fact243 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact611 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact612 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact613 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact35 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact614 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1293 fact15 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact615 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact616 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact617 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic37 _ _ _ fact40 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact618 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic72 _ _ _ Shared02.fact1300 fact42 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact619 : TopologyByExample.TDSpace (sp60) :=
  propLogic56 _ _ _ fact1 Shared03.fact789 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact620 : ¬(T1Space (sp60)) :=
  propLogic34 _ _ _ Shared03.fact837 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact621 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic34 _ _ _ Shared03.fact1010 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact622 : ¬(T2Space (sp60)) :=
  propLogic34 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact623 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic34 _ _ _ Shared03.fact183 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact624 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic34 _ _ _ Shared03.fact1016 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact625 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic34 _ _ _ Shared03.fact1017 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact626 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic29 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact627 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic29 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic29 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact629 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic29 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic29 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact631 : CompactSpace (sp60) :=
  propLogic56 _ _ _ fact23 Shared03.fact158 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic29 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : ¬(PrespectralSpace (sp60)) :=
  propLogic29 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact634 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic56 _ _ _ fact243 Shared02.fact353 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact635 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic29 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact636 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic34 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact637 : ¬(Finite (sp60)) :=
  propLogic34 _ _ _ Shared03.fact1009 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact638 : Countable (sp60) :=
  propLogic56 _ _ _ fact15 Shared03.fact179 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact639 : ¬(FirstCountableTopology (sp60)) :=
  propLogic29 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact640 : ¬(SecondCountableTopology (sp60)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact641 : ¬(BaireSpace (sp60)) :=
  propLogic34 _ _ _ Shared03.fact804 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact642 : T0Space (sp60) :=
  propLogic56 _ _ _ fact42 Shared03.fact221 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact643 : TopologyByExample.TDSpace (sp69) :=
  propLogic72 _ _ _ fact1 Shared03.fact756 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact644 : TopologyByExample.TDSpace (sp46) :=
  propLogic33 _ _ fact643 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition645 : Nonempty (sp69) := by
  have h1359 : Nonempty (OnePoint ℚ) := condition95
  let : Nonempty (OnePoint ℚ) := h1359
  have h1358 : Nonempty (sp69) := inferInstance
  exact h1358
private theorem fact646 : ¬(T1Space (sp46)) :=
  have _h1360 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1363 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact648 : ¬(T2Space (sp46)) :=
  have _h1366 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact649 : TopologyByExample.DSpace (sp69) :=
  propLogic72 _ _ _ fact48 Shared03.fact609 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact650 : TopologyByExample.DSpace (sp46) :=
  propLogic33 _ _ fact649 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact629 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact652 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic31 _ _ fact651 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact654 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic31 _ _ fact653 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact655 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic37 _ _ _ Shared03.fact766 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic31 _ _ fact655 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact784 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact658 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic31 _ _ fact657 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact769 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact660 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic31 _ _ fact659 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact661 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact768 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic31 _ _ fact661 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact663 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact664 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic31 _ _ fact663 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact665 : CompactSpace (sp46) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact666 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic31 _ _ fact666 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact668 : ¬(PrespectralSpace (sp69)) :=
  propLogic39 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : ¬(PrespectralSpace (sp46)) :=
  propLogic31 _ _ fact668 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact670 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic72 _ _ _ fact243 Shared02.fact253 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic33 _ _ fact670 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact672 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic39 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic31 _ _ fact672 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact674 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1419 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact675 : ¬(Finite (sp69)) :=
  propLogic37 _ _ _ Shared02.fact267 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(Finite (sp46)) :=
  propLogic31 _ _ fact675 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact677 : Countable (sp69) :=
  propLogic72 _ _ _ fact15 Shared03.fact732 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact678 : Countable (sp46) :=
  propLogic33 _ _ fact677 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact679 : ¬(FirstCountableTopology (sp69)) :=
  propLogic39 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact680 : ¬(FirstCountableTopology (sp46)) :=
  propLogic31 _ _ fact679 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact681 : ¬(SecondCountableTopology (sp69)) :=
  propLogic39 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact682 : ¬(SecondCountableTopology (sp46)) :=
  propLogic31 _ _ fact681 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact683 : ¬(BaireSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact735 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact684 : ¬(BaireSpace (sp46)) :=
  propLogic31 _ _ fact683 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact685 : T0Space (sp69) :=
  propLogic72 _ _ _ fact42 Shared03.fact638 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact686 : T0Space (sp46) :=
  propLogic33 _ _ fact685 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact687 : T1Space (sp69) :=
  propLogic72 _ _ _ fact0 Shared03.fact608 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact688 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic37 _ _ _ Shared02.fact270 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact689 : ¬(T2Space (sp69)) :=
  propLogic37 _ _ _ Shared02.fact274 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact690 : CompactSpace (sp69) :=
  propLogic72 _ _ _ fact23 Shared03.fact739 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic37 _ _ _ Shared02.fact276 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact693 : ¬(T1Space (sp59)) :=
  propLogic39 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact694 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact695 : ¬(T2Space (sp59)) :=
  propLogic39 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact696 : TopologyByExample.DSpace (sp59) :=
  propLogic72 _ _ _ Shared03.fact400 fact48 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact697 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic72 _ _ _ Shared03.fact402 fact103 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact698 : TopologyByExample.SoberSpace (sp59) :=
  propLogic72 _ _ _ Shared03.fact401 fact106 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact699 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic39 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact700 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic37 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact701 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic37 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact702 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic37 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact703 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic37 _ _ _ fact21 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact704 : CompactSpace (sp59) :=
  propLogic72 _ _ _ Shared03.fact155 fact23 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact705 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic37 _ _ _ fact25 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact706 : ¬(PrespectralSpace (sp59)) :=
  propLogic37 _ _ _ fact27 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact707 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic72 _ _ _ Shared03.fact404 fact243 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact708 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic37 _ _ _ fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact709 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic39 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact710 : ¬(Finite (sp59)) :=
  propLogic39 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact711 : Countable (sp59) :=
  propLogic72 _ _ _ Shared03.fact177 fact15 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact712 : ¬(FirstCountableTopology (sp59)) :=
  propLogic37 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact713 : ¬(SecondCountableTopology (sp59)) :=
  propLogic37 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact714 : ¬(BaireSpace (sp59)) :=
  propLogic37 _ _ _ fact40 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact715 : T0Space (sp59) :=
  propLogic72 _ _ _ Shared03.fact219 fact42 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact716 : TopologyByExample.TDSpace (sp64) :=
  propLogic33 _ _ fact1 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact717 : ¬(T1Space (sp64)) :=
  have _h1506 : Nonempty (OnePoint ℚ) := condition95
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1509 : Nonempty (OnePoint ℚ) := condition95
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact719 : ¬(T2Space (sp64)) :=
  have _h1512 : Nonempty (OnePoint ℚ) := condition95
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact720 : TopologyByExample.DSpace (sp64) :=
  propLogic33 _ _ fact48 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact721 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic33 _ _ fact103 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact722 : TopologyByExample.SoberSpace (sp64) :=
  propLogic33 _ _ fact106 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact723 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic31 _ _ fact11 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact724 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic31 _ _ fact13 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact725 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic31 _ _ fact18 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact726 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic31 _ _ fact17 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact727 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic31 _ _ fact21 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact728 : CompactSpace (sp64) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact729 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic31 _ _ fact25 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact730 : ¬(PrespectralSpace (sp64)) :=
  propLogic31 _ _ fact27 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact731 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic33 _ _ fact243 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic31 _ _ fact30 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact733 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1541 : Nonempty (OnePoint ℚ) := condition95
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact734 : ¬(Finite (sp64)) :=
  propLogic31 _ _ fact35 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact735 : Countable (sp64) :=
  propLogic33 _ _ fact15 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact736 : ¬(FirstCountableTopology (sp64)) :=
  propLogic31 _ _ fact10 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact737 : ¬(SecondCountableTopology (sp64)) :=
  propLogic31 _ _ fact16 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact738 : ¬(BaireSpace (sp64)) :=
  propLogic31 _ _ fact40 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact739 : T0Space (sp64) :=
  propLogic33 _ _ fact42 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact740 : TopologyByExample.TDSpace (sp56) :=
  propLogic72 _ _ _ fact1 Shared01.fact410 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact741 : T1Space (sp56) :=
  propLogic72 _ _ _ fact0 Shared01.fact400 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact742 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic37 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact743 : ¬(T2Space (sp56)) :=
  propLogic37 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact744 : TopologyByExample.DSpace (sp56) :=
  propLogic72 _ _ _ fact48 Shared01.fact401 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact745 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic72 _ _ _ fact103 Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact746 : TopologyByExample.SoberSpace (sp56) :=
  propLogic72 _ _ _ fact106 Shared01.fact409 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact747 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic37 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact748 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic37 _ _ _ fact564 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact749 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic37 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact750 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic37 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact751 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic37 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact752 : CompactSpace (sp56) :=
  propLogic72 _ _ _ fact23 Shared01.fact391 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact753 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic37 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact754 : ¬(PrespectralSpace (sp56)) :=
  propLogic37 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact755 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic72 _ _ _ fact243 Shared01.fact390 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact756 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic37 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact757 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic37 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact758 : ¬(Finite (sp56)) :=
  propLogic37 _ _ _ fact588 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact759 : Countable (sp56) :=
  propLogic72 _ _ _ fact15 Shared01.fact399 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact760 : ¬(FirstCountableTopology (sp56)) :=
  propLogic37 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact761 : ¬(SecondCountableTopology (sp56)) :=
  propLogic37 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact762 : ¬(BaireSpace (sp56)) :=
  propLogic39 _ _ _ fact40 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact763 : T0Space (sp56) :=
  propLogic72 _ _ _ fact42 Shared01.fact412 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp68)))
private theorem fact764 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1539 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact765 : ¬(T1Space (sp7)) :=
  propLogic39 _ _ _ Shared03.fact837 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact766 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact1010 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact767 : ¬(T2Space (sp7)) :=
  propLogic39 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact768 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact183 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact769 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact1016 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact770 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact1017 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact771 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1502 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact772 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact363 Shared02.fact1366 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact773 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1503 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact774 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1506 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact775 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact172 Shared00.fact1518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact776 : CompactSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact158 Shared02.fact1359 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact777 : LocallyCompactSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact171 Shared00.fact1529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact778 : PrespectralSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact776 Shared00.fact1514 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact779 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact353 Shared02.fact1357 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact780 : TopologicalSpace.NoetherianSpace (sp7) :=
  propLogic72 _ _ _ Shared03.fact157 Shared00.fact1530 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact781 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact782 : ¬(Finite (sp7)) :=
  propLogic39 _ _ _ Shared03.fact1009 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact783 : ¬(Countable (sp7)) :=
  propLogic37 _ _ _ Shared00.fact1520 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact784 : FirstCountableTopology (sp7) :=
  propLogic72 _ _ _ Shared03.fact781 Shared02.fact1363 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact785 : ¬(SecondCountableTopology (sp7)) :=
  propLogic37 _ _ _ Shared02.fact1368 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact786 : ¬(BaireSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact787 : T0Space (sp7) :=
  propLogic72 _ _ _ Shared03.fact221 Shared02.fact1372 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact788 : TopologyByExample.TDSpace (sp42) :=
  propLogic32 _ _ _ Shared03.fact1274 Shared03.fact757 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact789 : T1Space (sp42) :=
  propLogic32 _ _ _ Shared01.fact638 Shared03.fact759 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact790 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact791 : ¬(T2Space (sp42)) :=
  propLogic30 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact792 : TopologyByExample.DSpace (sp42) :=
  propLogic32 _ _ _ Shared03.fact1256 Shared03.fact747 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact793 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact761 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact794 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact755 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact795 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1225 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact796 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1268 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact797 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1233 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact798 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1237 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact799 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared03.fact1248 Shared03.fact745 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact800 : ¬(CompactSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact801 : LocallyCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared01.fact627 Shared03.fact751 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact802 : ¬(PrespectralSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact803 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact738 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact804 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1265 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact805 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic27 _ _ _ Shared01.fact640 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact806 : ¬(Finite (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1260 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact807 : ¬(Countable (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact808 : FirstCountableTopology (sp42) :=
  propLogic32 _ _ _ Shared01.fact626 Shared03.fact749 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact809 : SecondCountableTopology (sp42) :=
  propLogic32 _ _ _ Shared01.fact632 Shared03.fact754 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact810 : ¬(BaireSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact736 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact811 : T0Space (sp42) :=
  propLogic32 _ _ _ Shared03.fact1278 Shared03.fact758 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact812 : TopologyByExample.TDSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact410 Shared02.fact521 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact813 : ¬(T1Space (sp5)) :=
  propLogic37 _ _ _ Shared02.fact523 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact814 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic39 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact815 : ¬(T2Space (sp5)) :=
  propLogic39 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact816 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact509 («conditional_rule.sum-d-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact817 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact526 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact818 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact520 («conditional_rule.sum-sober» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact819 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic39 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic39 _ _ _ fact564 («conditional_rule.sum-scott» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic39 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic39 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact823 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic39 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact824 : CompactSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact391 Shared02.fact504 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact825 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic39 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact826 : ¬(PrespectralSpace (sp5)) :=
  propLogic39 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact827 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic37 _ _ _ Shared02.fact503 («conditional_rule.sum-coherent» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic39 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic39 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact830 : ¬(Finite (sp5)) :=
  propLogic39 _ _ _ fact588 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact831 : ¬(Countable (sp5)) :=
  propLogic37 _ _ _ Shared02.fact508 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact832 : ¬(FirstCountableTopology (sp5)) :=
  propLogic39 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact833 : ¬(SecondCountableTopology (sp5)) :=
  propLogic39 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact834 : BaireSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact388 Shared02.fact501 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact835 : T0Space (sp5) :=
  propLogic72 _ _ _ Shared01.fact412 Shared02.fact522 («conditional_rule.sum-t0» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact836 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ _ Shared01.fact410 Shared02.fact390 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact837 : TopologyByExample.TDSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact829 fact836 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition838 : Nonempty (sp68) := by
  have h1753 : Nonempty (sp68) := inferInstance
  exact h1753
private theorem fact839 : ¬(T1Space (sp31)) :=
  have _h1754 : Nonempty (sp68) := condition838
  have _h1755 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact391 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact840 : ¬(T1Space (sp14)) :=
  propLogic37 _ _ _ fact839 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact826 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact842 : ¬(T2Space (sp14)) :=
  propLogic39 _ _ _ Shared03.fact839 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact843 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ _ Shared01.fact401 Shared03.fact853 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact844 : TopologyByExample.DSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact798 fact843 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact845 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact799 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact846 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact800 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact847 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic39 _ _ _ Shared03.fact794 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact848 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact830 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact849 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact802 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact850 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact801 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact851 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  have _h1780 : Nonempty (sp68) := condition838
  have _h1781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact573 («conditional_rule.product-core-compact» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact852 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic37 _ _ _ fact851 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact853 : CompactSpace (sp31) :=
  propLogic6 _ _ _ Shared01.fact391 Shared03.fact870 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact854 : CompactSpace (sp14) :=
  propLogic72 _ _ _ Shared03.fact810 fact853 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact855 : ¬(LocallyCompactSpace (sp31)) :=
  have _h1790 : Nonempty (sp68) := condition838
  have _h1791 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic57 _ _ _ fact576 («conditional_rule.product-locally-compact-factors» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact856 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic37 _ _ _ fact855 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact857 : ¬(PrespectralSpace (sp31)) :=
  have _h1796 : Nonempty (sp68) := condition838
  have _h1797 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact578 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : ¬(PrespectralSpace (sp14)) :=
  propLogic37 _ _ _ fact857 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact859 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  have _h1802 : Nonempty (sp68) := condition838
  have _h1803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic54 _ _ _ _ _ Shared03.fact865 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact860 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic37 _ _ _ fact859 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact861 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  have _h1808 : Nonempty (sp68) := condition838
  have _h1809 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact386 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact862 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic37 _ _ _ fact861 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact843 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact864 : ¬(Finite (sp14)) :=
  propLogic39 _ _ _ Shared03.fact823 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact865 : ¬(Countable (sp14)) :=
  propLogic39 _ _ _ Shared03.fact819 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact866 : ¬(FirstCountableTopology (sp14)) :=
  propLogic39 _ _ _ Shared03.fact793 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact867 : ¬(SecondCountableTopology (sp14)) :=
  propLogic39 _ _ _ Shared03.fact822 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact868 : BaireSpace (sp31) :=
  have _h1824 : Nonempty (sp68) := condition838
  have _h1825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic61 _ _ _ _ _ _ _ Shared01.fact388 Shared03.fact850 Shared03.fact855 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact869 : BaireSpace (sp14) :=
  propLogic72 _ _ _ Shared02.fact568 fact868 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact870 : T0Space (sp31) :=
  propLogic6 _ _ _ Shared01.fact412 Shared03.fact884 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact871 : T0Space (sp14) :=
  propLogic72 _ _ _ Shared03.fact835 fact870 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp31)))
private theorem fact872 : TopologyByExample.TDSpace (sp35) :=
  propLogic6 _ _ _ Shared01.fact410 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact873 : TopologyByExample.TDSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact829 fact872 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact874 : T1Space (sp35) :=
  propLogic6 _ _ _ Shared01.fact400 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact875 : T1Space (sp17) :=
  propLogic72 _ _ _ Shared03.fact797 fact874 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact876 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic39 _ _ _ Shared03.fact826 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact877 : ¬(T2Space (sp17)) :=
  propLogic39 _ _ _ Shared03.fact839 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact878 : TopologyByExample.DSpace (sp35) :=
  propLogic6 _ _ _ Shared01.fact401 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact879 : TopologyByExample.DSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact798 fact878 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact880 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic39 _ _ _ Shared03.fact799 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact881 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic39 _ _ _ Shared03.fact800 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact882 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic39 _ _ _ Shared03.fact794 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact883 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic39 _ _ _ Shared03.fact830 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact884 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic39 _ _ _ Shared03.fact802 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact885 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic39 _ _ _ Shared03.fact801 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact886 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  have _h1862 : Nonempty (sp68) := condition838
  have _h1863 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic29 _ _ _ fact573 («conditional_rule.product-core-compact» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact887 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic37 _ _ _ fact886 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact888 : CompactSpace (sp35) :=
  propLogic6 _ _ _ Shared01.fact391 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact889 : CompactSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact810 fact888 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact890 : ¬(LocallyCompactSpace (sp35)) :=
  have _h1872 : Nonempty (sp68) := condition838
  have _h1873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic57 _ _ _ fact576 («conditional_rule.product-locally-compact-factors» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact891 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic37 _ _ _ fact890 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact892 : ¬(PrespectralSpace (sp35)) :=
  have _h1878 : Nonempty (sp68) := condition838
  have _h1879 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic29 _ _ _ fact578 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact893 : ¬(PrespectralSpace (sp17)) :=
  propLogic37 _ _ _ fact892 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h1884 : Nonempty (sp68) := condition838
  have _h1885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic54 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact895 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic37 _ _ _ fact894 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact896 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h1890 : Nonempty (sp68) := condition838
  have _h1891 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact897 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic37 _ _ _ fact896 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact898 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic39 _ _ _ Shared03.fact843 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact899 : ¬(Finite (sp17)) :=
  propLogic39 _ _ _ Shared03.fact823 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact900 : ¬(Countable (sp17)) :=
  propLogic39 _ _ _ Shared03.fact819 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact901 : ¬(FirstCountableTopology (sp17)) :=
  propLogic39 _ _ _ Shared03.fact793 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact902 : ¬(SecondCountableTopology (sp17)) :=
  propLogic39 _ _ _ Shared03.fact822 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact903 : BaireSpace (sp35) :=
  have _h1906 : Nonempty (sp68) := condition838
  have _h1907 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic61 _ _ _ _ _ _ _ Shared01.fact388 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact904 : BaireSpace (sp17) :=
  propLogic72 _ _ _ Shared02.fact568 fact903 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact905 : T0Space (sp35) :=
  propLogic6 _ _ _ Shared01.fact412 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact906 : T0Space (sp17) :=
  propLogic72 _ _ _ Shared03.fact835 fact905 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact907 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic27 _ _ _ Shared03.fact1065 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact908 : ¬(T1Space (sp12)) :=
  propLogic27 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1920 : Nonempty (sp68) := condition838
  have _h1921 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic70 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact910 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic30 _ _ _ fact909 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact911 : ¬(T2Space (sp35)) :=
  have _h1926 : Nonempty (sp68) := condition838
  have _h1927 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact912 : ¬(T2Space (sp12)) :=
  propLogic30 _ _ _ fact911 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact913 : TopologyByExample.DSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1060 fact878 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact914 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic6 _ _ _ Shared01.fact414 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact915 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1059 fact914 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact916 : TopologyByExample.SoberSpace (sp35) :=
  propLogic6 _ _ _ Shared01.fact409 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact917 : TopologyByExample.SoberSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1058 fact916 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact918 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h1942 : Nonempty (sp68) := condition838
  have _h1943 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact919 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic30 _ _ _ fact918 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact920 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h1948 : Nonempty (sp68) := condition838
  have _h1949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic55 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact921 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic30 _ _ _ fact920 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact922 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h1954 : Nonempty (sp68) := condition838
  have _h1955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic30 _ _ _ fact922 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h1960 : Nonempty (sp68) := condition838
  have _h1961 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact925 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic30 _ _ _ fact924 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact926 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic30 _ _ _ fact886 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact927 : CompactSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1052 fact888 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact928 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic30 _ _ _ fact890 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact929 : ¬(PrespectralSpace (sp12)) :=
  propLogic30 _ _ _ fact892 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact930 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic30 _ _ _ fact894 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact931 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic30 _ _ _ fact896 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact932 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1978 : Nonempty (sp68) := condition838
  have _h1979 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact933 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic30 _ _ _ fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact934 : ¬(Finite (sp35)) :=
  have _h1984 : Nonempty (sp68) := condition838
  have _h1985 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact935 : ¬(Finite (sp12)) :=
  propLogic30 _ _ _ fact934 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact936 : ¬(Countable (sp35)) :=
  have _h1990 : Nonempty (sp68) := condition838
  have _h1991 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic34 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact937 : ¬(Countable (sp12)) :=
  propLogic30 _ _ _ fact936 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact938 : ¬(FirstCountableTopology (sp35)) :=
  have _h1996 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic16 _ _ Shared01.fact405 («conditional_rule.product-first-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact939 : ¬(FirstCountableTopology (sp12)) :=
  propLogic30 _ _ _ fact938 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact940 : ¬(SecondCountableTopology (sp35)) :=
  have _h2001 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition96
  propLogic16 _ _ Shared01.fact408 («conditional_rule.product-second-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact941 : ¬(SecondCountableTopology (sp12)) :=
  propLogic30 _ _ _ fact940 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact942 : BaireSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1049 fact903 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact943 : T0Space (sp12) :=
  propLogic32 _ _ _ Shared03.fact1057 fact905 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact944 : TopologyByExample.TDSpace (sp62) :=
  propLogic72 _ _ _ Shared03.fact1274 Shared01.fact410 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact945 : T1Space (sp62) :=
  propLogic72 _ _ _ Shared01.fact638 Shared01.fact400 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact946 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic37 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact947 : ¬(T2Space (sp62)) :=
  propLogic37 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact948 : TopologyByExample.DSpace (sp62) :=
  propLogic72 _ _ _ Shared03.fact1256 Shared01.fact401 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact949 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic72 _ _ _ Shared01.fact639 Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact950 : TopologyByExample.SoberSpace (sp62) :=
  propLogic72 _ _ _ Shared01.fact634 Shared01.fact409 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact951 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic37 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact952 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic37 _ _ _ fact564 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic37 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact954 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic37 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact955 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic37 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact956 : ¬(CompactSpace (sp62)) :=
  propLogic39 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact957 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic37 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact958 : ¬(PrespectralSpace (sp62)) :=
  propLogic37 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact959 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic72 _ _ _ Shared01.fact612 Shared01.fact390 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact960 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic37 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact961 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic37 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact962 : ¬(Finite (sp62)) :=
  propLogic37 _ _ _ fact588 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact963 : ¬(Countable (sp62)) :=
  propLogic39 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact964 : ¬(FirstCountableTopology (sp62)) :=
  propLogic37 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact965 : ¬(SecondCountableTopology (sp62)) :=
  propLogic37 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact966 : BaireSpace (sp62) :=
  propLogic72 _ _ _ Shared01.fact606 Shared01.fact388 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact967 : T0Space (sp62) :=
  propLogic72 _ _ _ Shared03.fact1278 Shared01.fact412 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp68)))
private theorem fact968 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact969 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact968 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact970 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact969 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact971 : R0Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact970 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact972 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact973 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact974 : T0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact975 : T1Space TopologyByExample.SequentialFan :=
  propLogic13 _ _ _ fact971 fact974 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact976 : T1Space (sp66) :=
  propLogic20 _ _ fact975 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact977 : TopologyByExample.TDSpace (sp66) :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp66)))
private theorem fact978 : TopologyByExample.TDSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact1274 fact977 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact979 : T1Space (sp57) :=
  propLogic72 _ _ _ Shared01.fact638 fact976 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact980 : TopologyByExample.KCSpace (sp66) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact981 : TopologyByExample.KCSpace (sp57) :=
  propLogic72 _ _ _ Shared01.fact611 fact980 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact982 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact983 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact982 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact984 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic46 _ _ _ fact970 fact983 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact985 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact986 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic23 _ _ _ fact984 fact985 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact987 : ¬(T2Space (sp66)) :=
  propLogic84 _ _ _ fact986 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact988 : ¬(T2Space (sp57)) :=
  propLogic37 _ _ _ fact987 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact989 : TopologyByExample.DSpace (sp66) :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp66)))
private theorem fact990 : TopologyByExample.DSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact1256 fact989 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact991 : T25Space TopologyByExample.SequentialFan :=
  propLogic8 _ _ _ fact974 fact970 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact992 : T2Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact993 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ fact992 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact994 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic72 _ _ _ Shared01.fact639 fact993 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact995 : TopologyByExample.SoberSpace (sp66) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ fact992 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact996 : TopologyByExample.SoberSpace (sp57) :=
  propLogic72 _ _ _ Shared01.fact634 fact995 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact997 : ¬(FirstCountableTopology (sp66)) :=
  propLogic16 _ _ fact985 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact998 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic2 _ _ fact997 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp66)))
private theorem fact999 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic37 _ _ _ fact998 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1000 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic7 _ _ _ fact977 fact998 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp66)))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic37 _ _ _ fact1000 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1002 : Countable (sp66) :=
  propLogic20 _ _ fact982 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1003 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic18 _ _ fact985 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1004 : ¬(SecondCountableTopology (sp66)) :=
  propLogic16 _ _ fact1003 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1005 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic5 _ _ _ fact1002 fact1004 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp66)))
private theorem fact1006 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic2 _ _ fact1005 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp66)))
private theorem fact1007 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic37 _ _ _ fact1006 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1008 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic37 _ _ _ fact1005 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1009 : TopologyByExample.SoberSpace TopologyByExample.SequentialFan :=
  propLogic10 _ _ _ fact973 fact974 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.SequentialFan)))
private theorem fact1010 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact986 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1011 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.SequentialFan) :=
  propLogic26 _ _ _ fact1009 fact1010 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1012 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic118 _ _ _ _ fact1011 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1013 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic37 _ _ _ fact1012 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1014 : ¬(CompactSpace (sp57)) :=
  propLogic39 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1015 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic117 _ _ _ _ _ _ _ _ _ _ fact1010 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1016 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic37 _ _ _ fact1015 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1017 : ¬(PrespectralSpace (sp66)) :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp66)))
private theorem fact1018 : ¬(PrespectralSpace (sp57)) :=
  propLogic37 _ _ _ fact1017 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1019 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ fact992 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1020 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic72 _ _ _ Shared01.fact612 fact1019 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1021 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact1022 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact1003 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic128 _ _ _ _ _ fact982 fact975 fact1021 fact1022 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic16 _ _ fact1023 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic37 _ _ _ fact1024 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1026 : ¬(CompletelyRegularSpace (sp66)) :=
  propLogic82 _ _ _ _ fact975 fact986 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact1027 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic18 _ _ fact1026 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp66)))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic37 _ _ _ fact1027 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1029 : ¬(Finite (sp66)) :=
  propLogic15 _ _ fact1022 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1030 : ¬(Finite (sp57)) :=
  propLogic37 _ _ _ fact1029 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1031 : ¬(Countable (sp57)) :=
  propLogic39 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1032 : ¬(FirstCountableTopology (sp57)) :=
  propLogic37 _ _ _ fact997 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1033 : ¬(SecondCountableTopology (sp57)) :=
  propLogic37 _ _ _ fact1004 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1034 : BaireSpace (sp66) :=
  propLogic19 _ _ fact1021 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact1035 : BaireSpace (sp57) :=
  propLogic72 _ _ _ Shared01.fact606 fact1034 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1036 : T0Space (sp66) :=
  propLogic20 _ _ fact974 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1037 : T0Space (sp57) :=
  propLogic72 _ _ _ Shared03.fact1278 fact1036 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact1038 : TopologyByExample.TDSpace (sp24) :=
  propLogic56 _ _ _ Shared01.fact410 Shared02.fact233 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1039 : ¬(T1Space (sp24)) :=
  propLogic34 _ _ _ Shared03.fact717 («conditional_rule.sum-t1» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact707 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1041 : ¬(T2Space (sp24)) :=
  propLogic34 _ _ _ Shared03.fact719 («conditional_rule.sum-t2» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1042 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact698 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact706 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact713 («conditional_rule.sum-sober» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic29 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact700 («conditional_rule.sum-scott» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic29 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic29 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1049 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic29 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1050 : CompactSpace (sp24) :=
  propLogic56 _ _ _ Shared01.fact391 Shared03.fact688 («conditional_rule.sum-compact» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1051 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic29 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1052 : ¬(PrespectralSpace (sp24)) :=
  propLogic29 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1053 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic56 _ _ _ Shared01.fact390 Shared02.fact212 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic29 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic34 _ _ _ Shared03.fact727 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1056 : ¬(Finite (sp24)) :=
  propLogic34 _ _ _ Shared03.fact701 («conditional_rule.sum-finite» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1057 : ¬(Countable (sp24)) :=
  propLogic34 _ _ _ Shared03.fact696 («conditional_rule.sum-countable» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1058 : ¬(FirstCountableTopology (sp24)) :=
  propLogic29 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1059 : ¬(SecondCountableTopology (sp24)) :=
  propLogic34 _ _ _ Shared03.fact711 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1060 : BaireSpace (sp24) :=
  propLogic56 _ _ _ Shared01.fact388 Shared03.fact681 («conditional_rule.sum-baire» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1061 : T0Space (sp24) :=
  propLogic56 _ _ _ Shared01.fact412 Shared03.fact705 («conditional_rule.sum-t0» (X := (sp68)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1062 : TopologyByExample.TDSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact829 Shared01.fact410 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1063 : T1Space (sp49) :=
  propLogic56 _ _ _ Shared03.fact797 Shared01.fact400 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1064 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact826 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1065 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ Shared03.fact839 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1066 : TopologyByExample.DSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact798 Shared01.fact401 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1067 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact799 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1068 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact800 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1069 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic29 _ _ _ Shared03.fact794 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1070 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact830 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1071 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact802 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1072 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact801 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1073 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic34 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1074 : CompactSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact810 Shared01.fact391 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1075 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic34 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1076 : ¬(PrespectralSpace (sp49)) :=
  propLogic34 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1077 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic56 _ _ _ Shared00.fact344 Shared01.fact390 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1078 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic34 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1079 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact843 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1080 : ¬(Finite (sp49)) :=
  propLogic29 _ _ _ Shared03.fact823 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1081 : ¬(Countable (sp49)) :=
  propLogic29 _ _ _ Shared03.fact819 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1082 : ¬(FirstCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared03.fact793 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1083 : ¬(SecondCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared03.fact822 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1084 : BaireSpace (sp49) :=
  propLogic56 _ _ _ Shared02.fact568 Shared01.fact388 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1085 : T0Space (sp49) :=
  propLogic56 _ _ _ Shared03.fact835 Shared01.fact412 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp68)))
private theorem fact1086 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact1065 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1087 : ¬(T1Space (sp44)) :=
  propLogic39 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic37 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1089 : ¬(T2Space (sp44)) :=
  propLogic37 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1090 : TopologyByExample.DSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact1060 Shared01.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1091 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact1059 Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1092 : TopologyByExample.SoberSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact1058 Shared01.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic37 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic37 _ _ _ fact564 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic37 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic37 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1097 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic37 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1098 : CompactSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact1052 Shared01.fact391 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1099 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic37 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1100 : ¬(PrespectralSpace (sp44)) :=
  propLogic37 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1101 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact1051 Shared01.fact390 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic37 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic37 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1104 : ¬(Finite (sp44)) :=
  propLogic37 _ _ _ fact588 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1105 : ¬(Countable (sp44)) :=
  propLogic39 _ _ _ Shared03.fact1056 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1106 : ¬(FirstCountableTopology (sp44)) :=
  propLogic37 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1107 : ¬(SecondCountableTopology (sp44)) :=
  propLogic37 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1108 : BaireSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact1049 Shared01.fact388 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1109 : T0Space (sp44) :=
  propLogic72 _ _ _ Shared03.fact1057 Shared01.fact412 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp68)))
private theorem fact1110 : TopologyByExample.TDSpace (sp52) :=
  propLogic56 _ _ _ Shared01.fact1457 Shared01.fact410 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1111 : T1Space (sp52) :=
  propLogic56 _ _ _ Shared01.fact1461 Shared01.fact400 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic34 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1113 : ¬(T2Space (sp52)) :=
  propLogic34 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1114 : TopologyByExample.DSpace (sp52) :=
  propLogic56 _ _ _ Shared01.fact1453 Shared01.fact401 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1115 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic56 _ _ _ Shared01.fact1462 Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1116 : TopologyByExample.SoberSpace (sp52) :=
  propLogic56 _ _ _ Shared01.fact1455 Shared01.fact409 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic34 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1118 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic34 _ _ _ fact564 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1119 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic34 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1120 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic34 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1121 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic34 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1122 : CompactSpace (sp52) :=
  propLogic56 _ _ _ Shared01.fact1445 Shared01.fact391 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1123 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic34 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1124 : ¬(PrespectralSpace (sp52)) :=
  propLogic34 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1125 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic56 _ _ _ Shared01.fact1444 Shared01.fact390 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1126 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic34 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1127 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic34 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1128 : ¬(Finite (sp52)) :=
  propLogic34 _ _ _ fact588 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1129 : ¬(Countable (sp52)) :=
  propLogic29 _ _ _ Shared01.fact1450 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1130 : ¬(FirstCountableTopology (sp52)) :=
  propLogic34 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1131 : ¬(SecondCountableTopology (sp52)) :=
  propLogic34 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1132 : BaireSpace (sp52) :=
  propLogic56 _ _ _ Shared01.fact1441 Shared01.fact388 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1133 : T0Space (sp52) :=
  propLogic56 _ _ _ Shared01.fact1460 Shared01.fact412 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp68)))
private theorem fact1134 : TopologyByExample.TDSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1457 fact977 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1135 : T1Space (sp48) :=
  propLogic56 _ _ _ Shared01.fact1461 fact976 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1136 : TopologyByExample.KCSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1443 fact980 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1137 : ¬(T2Space (sp48)) :=
  propLogic34 _ _ _ fact987 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1138 : TopologyByExample.DSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1453 fact989 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1139 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1462 fact993 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1140 : TopologyByExample.SoberSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1455 fact995 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1141 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic34 _ _ _ fact998 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1142 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic34 _ _ _ fact1000 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1143 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic34 _ _ _ fact1006 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic34 _ _ _ fact1005 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1145 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic34 _ _ _ fact1012 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1146 : CompactSpace (sp66) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1147 : CompactSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1445 fact1146 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1148 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic34 _ _ _ fact1015 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1149 : ¬(PrespectralSpace (sp48)) :=
  propLogic34 _ _ _ fact1017 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1150 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1444 fact1019 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1151 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic34 _ _ _ fact1024 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1152 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic34 _ _ _ fact1027 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1153 : ¬(Finite (sp48)) :=
  propLogic34 _ _ _ fact1029 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1154 : ¬(Countable (sp48)) :=
  propLogic29 _ _ _ Shared01.fact1450 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1155 : ¬(FirstCountableTopology (sp48)) :=
  propLogic34 _ _ _ fact997 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1156 : ¬(SecondCountableTopology (sp48)) :=
  propLogic34 _ _ _ fact1004 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1157 : BaireSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact1441 fact1034 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1158 : T0Space (sp48) :=
  propLogic56 _ _ _ Shared01.fact1460 fact1036 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1159 : TopologyByExample.TDSpace (sp6) :=
  propLogic72 _ _ _ Shared01.fact410 Shared00.fact837 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1160 : ¬(T1Space (sp6)) :=
  propLogic37 _ _ _ Shared00.fact840 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1161 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1162 : ¬(T2Space (sp6)) :=
  propLogic39 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1163 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact820 («conditional_rule.sum-d-space» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1164 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact843 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1165 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact833 («conditional_rule.sum-sober» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1166 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic39 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1167 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic39 _ _ _ fact564 («conditional_rule.sum-scott» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1168 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic39 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1169 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic39 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1170 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic39 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1171 : CompactSpace (sp6) :=
  propLogic72 _ _ _ Shared01.fact391 Shared00.fact806 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1172 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic39 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1173 : ¬(PrespectralSpace (sp6)) :=
  propLogic39 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1174 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic37 _ _ _ Shared00.fact803 («conditional_rule.sum-coherent» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1175 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic39 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1176 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1177 : ¬(Finite (sp6)) :=
  propLogic39 _ _ _ fact588 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1178 : Countable (sp6) :=
  propLogic72 _ _ _ Shared01.fact399 Shared00.fact818 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1179 : ¬(FirstCountableTopology (sp6)) :=
  propLogic39 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1180 : ¬(SecondCountableTopology (sp6)) :=
  propLogic39 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1181 : BaireSpace (sp6) :=
  propLogic72 _ _ _ Shared01.fact388 Shared00.fact799 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1182 : T0Space (sp6) :=
  propLogic72 _ _ _ Shared01.fact412 Shared00.fact838 («conditional_rule.sum-t0» (X := (sp68)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1183 : TopologyByExample.TDSpace (sp11) :=
  propLogic33 _ _ fact424 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1184 : Nonempty (sp33) := by
  have h2480 : Nonempty (OnePoint ℚ) := condition95
  let : Nonempty (OnePoint ℚ) := h2480
  have h2479 : Nonempty (sp33) := inferInstance
  exact h2479
private theorem fact1185 : ¬(T1Space (sp11)) :=
  have _h2481 : Nonempty (sp33) := condition1184
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1186 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2484 : Nonempty (sp33) := condition1184
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1187 : ¬(T2Space (sp11)) :=
  have _h2487 : Nonempty (sp33) := condition1184
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1188 : TopologyByExample.DSpace (sp11) :=
  propLogic33 _ _ fact428 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1189 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic31 _ _ fact429 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1190 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ fact430 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1191 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic28 _ _ fact431 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1192 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic36 _ _ _ fact432 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1193 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ fact433 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1194 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ fact434 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1195 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic31 _ _ fact435 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1196 : CompactSpace (sp11) :=
  propLogic33 _ _ fact436 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1197 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic31 _ _ fact437 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1198 : ¬(PrespectralSpace (sp11)) :=
  propLogic31 _ _ fact438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1199 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic31 _ _ fact439 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1200 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ fact440 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1201 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2516 : Nonempty (sp33) := condition1184
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1202 : ¬(Finite (sp11)) :=
  propLogic31 _ _ fact442 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1203 : Countable (sp11) :=
  propLogic33 _ _ fact443 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1204 : ¬(FirstCountableTopology (sp11)) :=
  propLogic31 _ _ fact444 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1205 : ¬(SecondCountableTopology (sp11)) :=
  propLogic31 _ _ fact445 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1206 : BaireSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1207 : T0Space (sp11) :=
  propLogic33 _ _ fact447 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1208 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic27 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1209 : ¬(T1Space (sp10)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1210 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic27 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1211 : ¬(T2Space (sp10)) :=
  propLogic27 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1212 : TopologyByExample.DSpace (sp10) :=
  propLogic32 _ _ _ Shared03.fact400 fact843 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1213 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic6 _ _ _ Shared01.fact414 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1214 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic32 _ _ _ Shared03.fact402 fact1213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1215 : TopologyByExample.SoberSpace (sp31) :=
  propLogic6 _ _ _ Shared01.fact409 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1216 : TopologyByExample.SoberSpace (sp10) :=
  propLogic32 _ _ _ Shared03.fact401 fact1215 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1217 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic27 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1218 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  have _h2552 : Nonempty (sp68) := condition838
  have _h2553 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic35 _ _ _ _ _ fact564 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1219 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic30 _ _ _ fact1218 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1220 : ¬(TopologyByExample.BSpace (sp31)) :=
  have _h2558 : Nonempty (sp68) := condition838
  have _h2559 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact567 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic30 _ _ _ fact1220 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp31)) :=
  have _h2564 : Nonempty (sp68) := condition838
  have _h2565 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact566 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1223 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic30 _ _ _ fact1222 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1224 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic30 _ _ _ fact851 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1225 : CompactSpace (sp10) :=
  propLogic32 _ _ _ Shared03.fact155 fact853 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1226 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic30 _ _ _ fact855 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1227 : ¬(PrespectralSpace (sp10)) :=
  propLogic30 _ _ _ fact857 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1228 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic30 _ _ _ fact859 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1229 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic30 _ _ _ fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1230 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic27 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1231 : ¬(Finite (sp10)) :=
  propLogic27 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1232 : Countable (sp31) :=
  propLogic6 _ _ _ Shared01.fact399 Shared02.fact381 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1233 : Countable (sp10) :=
  propLogic32 _ _ _ Shared03.fact177 fact1232 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1234 : ¬(FirstCountableTopology (sp31)) :=
  have _h2590 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic16 _ _ Shared01.fact405 («conditional_rule.product-first-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1235 : ¬(FirstCountableTopology (sp10)) :=
  propLogic30 _ _ _ fact1234 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1236 : ¬(SecondCountableTopology (sp31)) :=
  have _h2595 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic16 _ _ Shared01.fact408 («conditional_rule.product-second-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1237 : ¬(SecondCountableTopology (sp10)) :=
  propLogic30 _ _ _ fact1236 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1238 : BaireSpace (sp10) :=
  propLogic32 _ _ _ Shared03.fact403 fact868 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1239 : T0Space (sp10) :=
  propLogic32 _ _ _ Shared03.fact219 fact870 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact1240 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2603 : Nonempty (sp68) := condition838
  have _h2604 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic70 _ _ _ Shared02.fact385 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1241 : ¬(T2Space (sp31)) :=
  have _h2607 : Nonempty (sp68) := condition838
  have _h2608 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact392 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp31)) :=
  have _h2611 : Nonempty (sp68) := condition838
  have _h2612 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic29 _ _ _ fact562 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2615 : Nonempty (sp68) := condition838
  have _h2616 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact395 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1244 : ¬(Finite (sp31)) :=
  have _h2619 : Nonempty (sp68) := condition838
  have _h2620 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition483
  propLogic34 _ _ _ Shared02.fact383 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1245 : TopologyByExample.TDSpace (sp40) :=
  propLogic56 _ _ _ Shared01.fact410 Shared03.fact987 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1246 : T1Space (sp40) :=
  propLogic56 _ _ _ Shared01.fact400 Shared03.fact981 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1247 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact406 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1248 : ¬(T2Space (sp40)) :=
  propLogic29 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1249 : TopologyByExample.DSpace (sp40) :=
  propLogic56 _ _ _ Shared01.fact401 Shared02.fact822 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1250 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic56 _ _ _ Shared01.fact414 Shared02.fact1396 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1251 : TopologyByExample.SoberSpace (sp40) :=
  propLogic56 _ _ _ Shared01.fact409 Shared02.fact1393 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1252 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic29 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1253 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic29 _ _ _ fact564 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1254 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic29 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1255 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic29 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1256 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic29 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1257 : CompactSpace (sp40) :=
  propLogic56 _ _ _ Shared01.fact391 Shared03.fact995 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1258 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic29 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1259 : ¬(PrespectralSpace (sp40)) :=
  propLogic29 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1260 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic34 _ _ _ Shared03.fact993 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1261 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic29 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1262 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic29 _ _ _ Shared01.fact415 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1263 : ¬(Finite (sp40)) :=
  propLogic29 _ _ _ fact588 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1264 : Countable (sp40) :=
  propLogic56 _ _ _ Shared01.fact399 Shared03.fact1004 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1265 : ¬(FirstCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1266 : ¬(SecondCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1267 : BaireSpace (sp40) :=
  propLogic56 _ _ _ Shared01.fact388 Shared02.fact842 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1268 : T0Space (sp40) :=
  propLogic56 _ _ _ Shared01.fact412 Shared03.fact1020 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1269 : TopologyByExample.TDSpace (sp43) :=
  propLogic72 _ _ _ Shared01.fact382 fact977 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1270 : T1Space (sp43) :=
  propLogic72 _ _ _ Shared01.fact378 fact976 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1271 : TopologyByExample.KCSpace (sp43) :=
  propLogic72 _ _ _ Shared01.fact370 fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1272 : ¬(T2Space (sp43)) :=
  propLogic37 _ _ _ fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1273 : TopologyByExample.DSpace (sp43) :=
  propLogic72 _ _ _ Shared01.fact379 fact989 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1274 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic72 _ _ _ Shared01.fact385 fact993 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1275 : TopologyByExample.SoberSpace (sp43) :=
  propLogic72 _ _ _ Shared01.fact375 fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic39 _ _ _ Shared01.fact362 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1277 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact383 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact365 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1280 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact376 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1281 : ¬(CompactSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1282 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact361 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1283 : ¬(PrespectralSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact374 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1284 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic72 _ _ _ Shared01.fact371 fact1019 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic39 _ _ _ Shared01.fact381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic37 _ _ _ fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1287 : ¬(Finite (sp43)) :=
  propLogic39 _ _ _ Shared01.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1288 : Countable (sp43) :=
  propLogic72 _ _ _ Shared01.fact377 fact1002 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1289 : ¬(FirstCountableTopology (sp43)) :=
  propLogic37 _ _ _ fact997 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1290 : ¬(SecondCountableTopology (sp43)) :=
  propLogic37 _ _ _ fact1004 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1291 : BaireSpace (sp43) :=
  propLogic72 _ _ _ Shared01.fact367 fact1034 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1292 : T0Space (sp43) :=
  propLogic72 _ _ _ Shared01.fact384 fact1036 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp66)))
private theorem fact1293 : TopologyByExample.TDSpace (sp39) :=
  propLogic56 _ _ _ Shared01.fact410 Shared03.fact926 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1294 : ¬(T1Space (sp39)) :=
  propLogic34 _ _ _ Shared03.fact929 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1197 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1296 : ¬(T2Space (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1204 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1297 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact913 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact923 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact924 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic29 _ _ _ fact562 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact564 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic29 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic29 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1304 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic29 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1305 : CompactSpace (sp39) :=
  propLogic56 _ _ _ Shared01.fact391 Shared03.fact1384 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1306 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic29 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1307 : ¬(PrespectralSpace (sp39)) :=
  propLogic29 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1308 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic56 _ _ _ Shared01.fact390 Shared03.fact1143 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic29 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1208 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1311 : ¬(Finite (sp39)) :=
  propLogic34 _ _ _ Shared03.fact1196 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1312 : Countable (sp39) :=
  propLogic56 _ _ _ Shared01.fact399 Shared03.fact919 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1313 : ¬(FirstCountableTopology (sp39)) :=
  propLogic29 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1314 : ¬(SecondCountableTopology (sp39)) :=
  propLogic29 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1315 : BaireSpace (sp39) :=
  propLogic56 _ _ _ Shared01.fact388 Shared03.fact909 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1316 : T0Space (sp39) :=
  propLogic56 _ _ _ Shared01.fact412 Shared03.fact922 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1317 : TopologyByExample.TDSpace (sp45) :=
  propLogic33 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1318 : ¬(T1Space (sp45)) :=
  have _h2769 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2772 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1320 : ¬(T2Space (sp45)) :=
  have _h2775 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1321 : TopologyByExample.DSpace (sp45) :=
  propLogic33 _ _ fact649 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1322 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic31 _ _ fact651 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1323 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic31 _ _ fact653 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic28 _ _ fact655 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1325 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic36 _ _ _ fact657 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ fact659 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1327 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ fact661 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1328 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic31 _ _ fact663 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1329 : CompactSpace (sp45) :=
  propLogic33 _ _ fact690 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1330 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic31 _ _ fact666 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1331 : ¬(PrespectralSpace (sp45)) :=
  propLogic31 _ _ fact668 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1332 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic33 _ _ fact670 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1333 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ fact672 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2804 : Nonempty (sp69) := condition645
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1335 : ¬(Finite (sp45)) :=
  propLogic31 _ _ fact675 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1336 : Countable (sp45) :=
  propLogic33 _ _ fact677 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1337 : ¬(FirstCountableTopology (sp45)) :=
  propLogic31 _ _ fact679 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1338 : ¬(SecondCountableTopology (sp45)) :=
  propLogic31 _ _ fact681 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1339 : BaireSpace (sp45) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1340 : T0Space (sp45) :=
  propLogic33 _ _ fact685 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1341 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1342 : ¬(T1Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1343 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1344 : ¬(T2Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1345 : TopologyByExample.DSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact400 Shared01.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1346 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact402 Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1347 : TopologyByExample.SoberSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact401 Shared01.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1348 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic39 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1349 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic37 _ _ _ fact564 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1350 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic37 _ _ _ fact567 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1351 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic37 _ _ _ fact566 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1352 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic37 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1353 : CompactSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact155 Shared01.fact391 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1354 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic37 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1355 : ¬(PrespectralSpace (sp41)) :=
  propLogic37 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1356 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact404 Shared01.fact390 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1357 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic37 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1358 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1359 : ¬(Finite (sp41)) :=
  propLogic39 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1360 : Countable (sp41) :=
  propLogic72 _ _ _ Shared03.fact177 Shared01.fact399 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1361 : ¬(FirstCountableTopology (sp41)) :=
  propLogic37 _ _ _ Shared01.fact405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1362 : ¬(SecondCountableTopology (sp41)) :=
  propLogic37 _ _ _ Shared01.fact408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1363 : BaireSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact403 Shared01.fact388 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1364 : T0Space (sp41) :=
  propLogic72 _ _ _ Shared03.fact219 Shared01.fact412 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1365 : TopologyByExample.TDSpace (sp18) :=
  propLogic32 _ _ _ Shared03.fact1274 Shared02.fact521 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1366 : ¬(T1Space (sp18)) :=
  propLogic30 _ _ _ Shared02.fact523 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1367 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact514 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1368 : ¬(T2Space (sp18)) :=
  propLogic30 _ _ _ Shared02.fact525 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1369 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact509 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1370 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact526 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1371 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact520 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1372 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1225 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1373 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1268 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1374 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1233 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1375 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1237 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1376 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic32 _ _ _ Shared03.fact1248 Shared02.fact506 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1377 : ¬(CompactSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1378 : LocallyCompactSpace (sp18) :=
  propLogic32 _ _ _ Shared01.fact627 Shared02.fact515 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1379 : ¬(PrespectralSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1380 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact503 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1381 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1265 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1382 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic27 _ _ _ Shared01.fact640 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1383 : ¬(Finite (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1260 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1384 : ¬(Countable (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1253 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1385 : FirstCountableTopology (sp18) :=
  propLogic32 _ _ _ Shared01.fact626 Shared02.fact512 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1386 : ¬(SecondCountableTopology (sp18)) :=
  propLogic30 _ _ _ Shared02.fact519 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1387 : BaireSpace (sp18) :=
  propLogic32 _ _ _ Shared01.fact606 Shared02.fact501 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1388 : T0Space (sp18) :=
  propLogic32 _ _ _ Shared03.fact1278 Shared02.fact522 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1389 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1390 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic30 _ _ _ fact1389 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1391 : ¬(T1Space (sp8)) :=
  propLogic39 _ _ _ Shared02.fact450 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1392 : ¬(T1Space (sp2)) :=
  propLogic30 _ _ _ fact1391 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1393 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic39 _ _ _ Shared02.fact444 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic30 _ _ _ fact1393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1395 : ¬(T2Space (sp8)) :=
  propLogic39 _ _ _ Shared02.fact451 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1396 : ¬(T2Space (sp2)) :=
  propLogic30 _ _ _ fact1395 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1397 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic37 _ _ _ Shared03.fact954 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ _ fact1397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1399 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact957 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic30 _ _ _ fact1399 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1379 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1402 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic72 _ _ _ Shared02.fact439 Shared03.fact970 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1403 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic32 _ _ _ Shared03.fact1389 fact1402 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1404 : LocallyCompactSpace (sp8) :=
  propLogic72 _ _ _ Shared02.fact438 Shared03.fact974 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1405 : LocallyCompactSpace (sp2) :=
  propLogic32 _ _ _ Shared03.fact1388 fact1404 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1406 : ¬(PrespectralSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact968 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1407 : ¬(PrespectralSpace (sp2)) :=
  propLogic30 _ _ _ fact1406 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1408 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact975 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic30 _ _ _ fact1408 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic39 _ _ _ Shared02.fact453 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic30 _ _ _ fact1410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1412 : ¬(Finite (sp8)) :=
  propLogic39 _ _ _ Shared02.fact442 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1413 : ¬(Finite (sp2)) :=
  propLogic30 _ _ _ fact1412 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1414 : ¬(Countable (sp8)) :=
  propLogic39 _ _ _ Shared02.fact440 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1415 : ¬(Countable (sp2)) :=
  propLogic30 _ _ _ fact1414 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1416 : TopologyByExample.CSpace (sp8) :=
  propLogic72 _ _ _ Shared02.fact433 Shared03.fact964 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1417 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact1539 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1418 : ¬(T1Space (sp9)) :=
  propLogic39 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact664 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1420 : ¬(T2Space (sp9)) :=
  propLogic39 _ _ _ Shared03.fact673 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1421 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact1361 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1422 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact1374 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1423 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic37 _ _ _ Shared02.fact1370 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic37 _ _ _ Shared00.fact1502 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1425 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact668 Shared02.fact1366 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact1503 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1427 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic37 _ _ _ Shared00.fact1506 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1428 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact164 Shared00.fact1518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1429 : CompactSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact153 Shared02.fact1359 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1430 : LocallyCompactSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact163 Shared00.fact1529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1431 : PrespectralSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact658 Shared00.fact1514 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1432 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact147 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact200 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact675 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1435 : ¬(Finite (sp9)) :=
  propLogic39 _ _ _ Shared03.fact661 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1436 : ¬(Countable (sp9)) :=
  propLogic37 _ _ _ Shared00.fact1520 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1437 : FirstCountableTopology (sp9) :=
  propLogic72 _ _ _ Shared03.fact662 Shared02.fact1363 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1438 : ¬(SecondCountableTopology (sp9)) :=
  propLogic37 _ _ _ Shared02.fact1368 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1439 : BaireSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact656 Shared02.fact1354 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1440 : T0Space (sp9) :=
  propLogic72 _ _ _ Shared03.fact218 Shared02.fact1372 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1441 : TopologyByExample.TDSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact1274 Shared02.fact233 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1442 : ¬(T1Space (sp51)) :=
  propLogic37 _ _ _ Shared03.fact717 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1443 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact707 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1444 : ¬(T2Space (sp51)) :=
  propLogic37 _ _ _ Shared03.fact719 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1445 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact698 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1446 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact706 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1447 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact713 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1448 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic39 _ _ _ Shared03.fact1225 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1449 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact700 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1450 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic39 _ _ _ Shared03.fact1233 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1451 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic39 _ _ _ Shared03.fact1237 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1452 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact1248 Shared03.fact693 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1453 : ¬(CompactSpace (sp51)) :=
  propLogic39 _ _ _ Shared03.fact1241 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1454 : LocallyCompactSpace (sp51) :=
  propLogic72 _ _ _ Shared01.fact627 Shared03.fact692 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1455 : ¬(PrespectralSpace (sp51)) :=
  propLogic39 _ _ _ Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1456 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic72 _ _ _ Shared01.fact612 Shared02.fact212 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1457 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic39 _ _ _ Shared03.fact1265 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1458 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic37 _ _ _ Shared03.fact727 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1459 : ¬(Finite (sp51)) :=
  propLogic37 _ _ _ Shared03.fact701 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1460 : ¬(Countable (sp51)) :=
  propLogic37 _ _ _ Shared03.fact696 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1461 : FirstCountableTopology (sp51) :=
  propLogic72 _ _ _ Shared01.fact626 Shared03.fact703 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1462 : ¬(SecondCountableTopology (sp51)) :=
  propLogic37 _ _ _ Shared03.fact711 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1463 : BaireSpace (sp51) :=
  propLogic72 _ _ _ Shared01.fact606 Shared03.fact681 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1464 : T0Space (sp51) :=
  propLogic72 _ _ _ Shared03.fact1278 Shared03.fact705 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1465 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1539 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1466 : ¬(T1Space (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1542 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1528 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1468 : ¬(T2Space (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1544 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1469 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1502 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1503 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1471 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1506 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1472 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact969 Shared00.fact1518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1473 : LocallyCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact959 Shared00.fact1529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1474 : ¬(PrespectralSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact955 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1475 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1422 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1476 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1548 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1477 : ¬(Finite (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1524 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1478 : ¬(Countable (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1520 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1479 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact978 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1480 : ¬(T1Space (sp26)) :=
  propLogic37 _ _ _ Shared02.fact450 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1481 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact444 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1482 : ¬(T2Space (sp26)) :=
  propLogic37 _ _ _ Shared02.fact451 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact441 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1484 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact448 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact449 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1486 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic39 _ _ _ Shared03.fact952 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1487 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic72 _ _ _ Shared03.fact1357 Shared02.fact445 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1488 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact956 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1489 : TopologyByExample.CSpace (sp26) :=
  propLogic72 _ _ _ Shared03.fact958 Shared02.fact433 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1490 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic72 _ _ _ Shared03.fact969 Shared02.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1491 : CompactSpace (sp26) :=
  propLogic72 _ _ _ Shared03.fact966 Shared02.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1492 : LocallyCompactSpace (sp26) :=
  propLogic72 _ _ _ Shared03.fact959 Shared02.fact438 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1493 : ¬(PrespectralSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact955 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1494 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic72 _ _ _ Shared03.fact1347 Shared02.fact435 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1495 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1422 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1496 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact453 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1497 : ¬(Finite (sp26)) :=
  propLogic37 _ _ _ Shared02.fact442 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1498 : ¬(Countable (sp26)) :=
  propLogic37 _ _ _ Shared02.fact440 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1499 : FirstCountableTopology (sp26) :=
  propLogic72 _ _ _ Shared03.fact972 Shared02.fact443 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1500 : ¬(SecondCountableTopology (sp26)) :=
  propLogic37 _ _ _ Shared02.fact447 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1501 : BaireSpace (sp26) :=
  propLogic72 _ _ _ Shared03.fact1340 Shared02.fact432 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1502 : T0Space (sp26) :=
  propLogic72 _ _ _ Shared03.fact949 Shared02.fact446 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1503 : TopologyByExample.ScatteredSpace (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1504 : T0Space (sp53) :=
  propLogic0 _ _ fact1503 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp53)))
private theorem fact1505 : AlexandrovDiscrete (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1506 : TopologyByExample.TDSpace (sp53) :=
  propLogic46 _ _ _ fact1504 fact1505 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp53)))
private theorem fact1507 : PreirreducibleSpace (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1508 : ∀ S : Set (Set (sp53)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact1507 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp53)))
private theorem fact1509 : ¬(Countable (sp53)) :=
  have h3154 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3154
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3154
    exact (not_countable))
private theorem fact1510 : ¬(DiscreteTopology (sp53)) :=
  propLogic51 _ _ _ fact1508 fact1509 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp53)) (h1 := h1))
private theorem fact1511 : ¬(T1Space (sp53)) :=
  propLogic25 _ _ _ fact1505 fact1510 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp53)))
private theorem fact1512 : FirstCountableTopology (sp53) :=
  propLogic0 _ _ fact1505 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp53)))
private theorem fact1513 : ¬(Finite (sp53)) :=
  have h3164 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3164
  have h3165 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3164
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3165
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3164
    let h_infinite := h3165
    exact (Infinite.not_finite))
private theorem fact1514 : ¬(Subsingleton (sp53)) :=
  propLogic18 _ _ fact1513 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp53)))
private theorem fact1515 : ¬(T2Space (sp53)) :=
  propLogic25 _ _ _ fact1507 fact1514 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp53)))
private theorem fact1516 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp53)) :=
  propLogic25 _ _ _ fact1512 fact1515 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp53)))
private theorem fact1517 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic2 _ _ fact1516 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp53)))
private theorem fact1518 : TopologyByExample.DSpace (sp53) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1519 : TopologyByExample.SoberSpace (sp53) :=
  propLogic10 _ _ _ fact1503 fact1504 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (sp53)))
private theorem fact1520 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic0 _ _ fact1519 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact1521 : TopologyByExample.BSpace (sp53) :=
  propLogic0 _ _ fact1505 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp53)))
private theorem fact1522 : TopologyByExample.CSpace (sp53) :=
  propLogic0 _ _ fact1521 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp53)))
private theorem fact1523 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic13 _ _ _ fact1522 fact1518 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp53)))
private theorem fact1524 : LocallyCompactSpace (sp53) :=
  propLogic0 _ _ fact1505 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp53)))
private theorem fact1525 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic1 _ _ fact1524 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp53)))
private theorem fact1526 : ¬(LindelofSpace (sp53)) :=
  have h3187 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3187
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3187
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1527 : ¬(SigmaCompactSpace (sp53)) :=
  propLogic18 _ _ fact1526 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp53)))
private theorem fact1528 : ¬(CompactSpace (sp53)) :=
  propLogic2 _ _ fact1527 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp53)))
private theorem fact1529 : PrespectralSpace (sp53) :=
  propLogic0 _ _ fact1521 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp53)))
private theorem fact1530 : TopologyByExample.CoherentSpace (sp53) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1531 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic129 _ _ _ _ fact1505 fact1518 fact1513 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp53)))
private theorem fact1532 : LocallyConnectedSpace (sp53) :=
  propLogic0 _ _ fact1507 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp53)))
private theorem fact1533 : ¬(TopologyByExample.CountablyMetacompactSpace (sp53)) :=
  have h3200 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3200
  have h3201 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3200
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3201
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3200
    let h_infinite := h3201
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1534 : ¬(TopologyByExample.CountablyParacompactSpace (sp53)) :=
  propLogic18 _ _ fact1533 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp53)))
private theorem fact1535 : ¬(PerfectlyNormalSpace (sp53)) :=
  propLogic18 _ _ fact1534 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp53)))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic25 _ _ _ fact1532 fact1535 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp53)))
private theorem fact1537 : ¬(SecondCountableTopology (sp53)) :=
  propLogic18 _ _ fact1526 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp53)))
private theorem fact1538 : BaireSpace (sp53) :=
  propLogic1 _ _ fact1503 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp53)))
private theorem fact1539 : TopologyByExample.TDSpace (sp15) :=
  propLogic33 _ _ fact788 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1540 : Nonempty (sp42) := by
  have h3213 : Nonempty (ℝ × ℝ) := condition375
  let : Nonempty (ℝ × ℝ) := h3213
  have h3212 : Nonempty (sp42) := inferInstance
  exact h3212
private theorem fact1541 : ¬(T1Space (sp15)) :=
  have _h3214 : Nonempty (sp42) := condition1540
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3217 : Nonempty (sp42) := condition1540
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1543 : ¬(T2Space (sp15)) :=
  have _h3220 : Nonempty (sp42) := condition1540
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1544 : TopologyByExample.DSpace (sp15) :=
  propLogic33 _ _ fact792 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1545 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic31 _ _ fact793 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1546 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic31 _ _ fact794 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ fact795 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1548 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic36 _ _ _ fact796 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1549 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic31 _ _ fact797 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1550 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic31 _ _ fact798 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1551 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic33 _ _ fact799 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1552 : ¬(CompactSpace (sp15)) :=
  propLogic31 _ _ fact800 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1553 : LocallyCompactSpace (sp15) :=
  propLogic33 _ _ fact801 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1554 : ¬(PrespectralSpace (sp15)) :=
  propLogic31 _ _ fact802 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1555 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic31 _ _ fact803 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic31 _ _ fact804 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3249 : Nonempty (sp42) := condition1540
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1558 : ¬(Finite (sp15)) :=
  propLogic31 _ _ fact806 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1559 : ¬(Countable (sp15)) :=
  propLogic31 _ _ fact807 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1560 : FirstCountableTopology (sp15) :=
  propLogic33 _ _ fact808 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1561 : SecondCountableTopology (sp15) :=
  propLogic33 _ _ fact809 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1562 : BaireSpace (sp15) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1563 : T0Space (sp15) :=
  propLogic33 _ _ fact811 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1564 : TopologyByExample.TDSpace (sp65) :=
  propLogic20 _ _ Shared03.fact1274 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1565 : ¬(T1Space (sp65)) :=
  have _h3266 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1566 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3269 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1567 : ¬(T2Space (sp65)) :=
  have _h3272 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1568 : TopologyByExample.DSpace (sp65) :=
  propLogic20 _ _ Shared03.fact1256 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1569 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic20 _ _ Shared01.fact639 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1570 : TopologyByExample.SoberSpace (sp65) :=
  propLogic20 _ _ Shared01.fact634 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1571 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic16 _ _ Shared03.fact1225 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1572 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic104 _ _ _ Shared03.fact1268 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1573 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic15 _ _ Shared03.fact1233 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1574 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic15 _ _ Shared03.fact1237 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1575 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic20 _ _ Shared03.fact1248 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1576 : ¬(CompactSpace (sp65)) :=
  propLogic15 _ _ Shared03.fact1241 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1577 : LocallyCompactSpace (sp65) :=
  propLogic20 _ _ Shared01.fact627 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1578 : ¬(PrespectralSpace (sp65)) :=
  propLogic15 _ _ Shared03.fact1243 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1579 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic20 _ _ Shared01.fact612 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1580 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic15 _ _ Shared03.fact1265 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1581 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3301 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1582 : ¬(Finite (sp65)) :=
  propLogic15 _ _ Shared03.fact1260 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1583 : ¬(Countable (sp65)) :=
  propLogic15 _ _ Shared03.fact1253 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1584 : FirstCountableTopology (sp65) :=
  propLogic20 _ _ Shared01.fact626 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1585 : SecondCountableTopology (sp65) :=
  propLogic20 _ _ Shared01.fact632 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1586 : BaireSpace (sp65) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1587 : T0Space (sp65) :=
  propLogic20 _ _ Shared03.fact1278 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1588 : TopologyByExample.TDSpace (sp67) :=
  propLogic20 _ _ Shared03.fact1274 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1589 : ¬(T1Space (sp67)) :=
  have _h3318 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1590 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h3321 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1591 : ¬(T2Space (sp67)) :=
  have _h3324 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1592 : TopologyByExample.DSpace (sp67) :=
  propLogic20 _ _ Shared03.fact1256 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1593 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic20 _ _ Shared01.fact639 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1594 : TopologyByExample.SoberSpace (sp67) :=
  propLogic20 _ _ Shared01.fact634 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1595 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic15 _ _ Shared03.fact1225 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1596 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic15 _ _ Shared03.fact1268 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1597 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic15 _ _ Shared03.fact1233 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1598 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic15 _ _ Shared03.fact1237 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1599 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic20 _ _ Shared03.fact1248 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1600 : CompactSpace (sp67) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1601 : LocallyCompactSpace (sp67) :=
  propLogic20 _ _ Shared01.fact627 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1602 : ¬(PrespectralSpace (sp67)) :=
  propLogic15 _ _ Shared03.fact1243 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1603 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic20 _ _ Shared01.fact612 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1604 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic15 _ _ Shared03.fact1265 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1605 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h3353 : Nonempty (ℝ × ℝ) := condition375
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1606 : ¬(Finite (sp67)) :=
  propLogic15 _ _ Shared03.fact1260 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1607 : ¬(Countable (sp67)) :=
  propLogic15 _ _ Shared03.fact1253 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1608 : FirstCountableTopology (sp67) :=
  propLogic20 _ _ Shared01.fact626 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1609 : SecondCountableTopology (sp67) :=
  propLogic20 _ _ Shared01.fact632 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1610 : BaireSpace (sp67) :=
  propLogic20 _ _ Shared01.fact606 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1611 : T0Space (sp67) :=
  propLogic20 _ _ Shared03.fact1278 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1612 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ Shared01.fact1029 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1613 : ¬(T1Space (sp16)) :=
  propLogic29 _ _ _ fact1612 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1614 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1615 : ¬(T2Space (sp16)) :=
  propLogic34 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1616 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1617 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1618 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic34 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1619 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1620 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1621 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1622 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic130 _ _ _ Shared03.fact1150 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1623 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ fact1622 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1624 : ¬(CompactSpace (sp16)) :=
  propLogic29 _ _ _ fact1623 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1625 : TopologyByExample.SoberSpace (OnePoint ℕ) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ Shared03.fact440 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1626 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic46 _ _ _ fact1625 Shared03.fact446 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1627 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic94 _ _ _ fact1626 Shared03.fact444 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1628 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic56 _ _ _ fact1627 Shared03.fact105 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1629 : LocallyCompactSpace (sp16) :=
  propLogic56 _ _ _ fact1628 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1630 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ Shared03.fact93 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1631 : ¬(PrespectralSpace (sp16)) :=
  propLogic29 _ _ _ fact1630 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1632 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ Shared03.fact440 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1633 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic94 _ _ _ fact1632 Shared01.fact225 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1634 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic56 _ _ _ fact1633 Shared03.fact99 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1635 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic56 _ _ _ fact1634 Shared03.fact6 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1636 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic130 _ _ _ Shared01.fact239 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1637 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ fact1636 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1638 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic29 _ _ _ fact1637 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1639 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1640 : ¬(Finite (sp16)) :=
  propLogic34 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1641 : ¬(FirstCountableTopology (sp16)) :=
  propLogic34 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1642 : ¬(SecondCountableTopology (sp16)) :=
  propLogic34 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1643 : ¬(BaireSpace (sp16)) :=
  propLogic34 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1644 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact1213 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1645 : ¬(T1Space (sp38)) :=
  propLogic29 _ _ _ fact1612 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1646 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact270 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1647 : ¬(T2Space (sp38)) :=
  propLogic34 _ _ _ Shared02.fact274 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact1212 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1649 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact629 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1650 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1651 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic34 _ _ _ Shared03.fact766 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1652 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact784 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1653 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact769 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1654 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact768 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1655 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic56 _ _ _ Shared03.fact1210 Shared03.fact744 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1656 : ¬(CompactSpace (sp38)) :=
  propLogic29 _ _ _ fact1623 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1657 : LocallyCompactSpace (sp38) :=
  propLogic56 _ _ _ fact1628 Shared03.fact743 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1658 : ¬(PrespectralSpace (sp38)) :=
  propLogic29 _ _ _ fact1630 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1659 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic56 _ _ _ fact1634 Shared02.fact253 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1660 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic29 _ _ _ fact1637 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact276 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1662 : ¬(Finite (sp38)) :=
  propLogic34 _ _ _ Shared02.fact267 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1663 : Countable (sp38) :=
  propLogic56 _ _ _ Shared03.fact1211 Shared03.fact732 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1664 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3476 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3475 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic108 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact447 Shared03.fact438 h3476
    exact h3475
private theorem fact1665 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic20 _ _ Shared01.fact234 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1666 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3479 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3474 : FirstCountableTopology (OnePoint ℕ) := propLogic46 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1664 fact1665 h3479
    exact h3474
private theorem fact1667 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic94 _ _ _ fact1666 Shared03.fact1171 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1668 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic56 _ _ _ fact1667 Shared03.fact117 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1669 : FirstCountableTopology (sp38) :=
  propLogic56 _ _ _ fact1668 Shared03.fact616 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1670 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic109 _ _ _ _ _ _ _ _ Shared03.fact438 Shared03.fact447 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1671 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ fact1670 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1672 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic94 _ _ _ fact1671 Shared03.fact1170 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1673 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic56 _ _ _ fact1672 Shared03.fact116 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1674 : SecondCountableTopology (sp38) :=
  propLogic56 _ _ _ fact1673 Shared03.fact615 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1675 : ¬(BaireSpace (sp38)) :=
  propLogic34 _ _ _ Shared03.fact735 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1676 : T0Space (sp38) :=
  propLogic56 _ _ _ Shared03.fact1214 Shared03.fact638 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1677 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1678 : ¬(T1Space (sp25)) :=
  propLogic39 _ _ _ Shared03.fact131 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1679 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact120 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1680 : ¬(T2Space (sp25)) :=
  propLogic39 _ _ _ Shared03.fact132 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1681 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact111 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1682 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact133 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1683 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact127 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1684 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic39 _ _ _ Shared03.fact96 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1685 : T1Space (OnePoint ℕ) :=
  propLogic20 _ _ Shared01.fact235 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1686 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1685 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1687 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic28 _ _ Shared03.fact1150 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1688 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic3 _ _ _ fact1685 fact1687 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1689 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic7 _ _ _ fact1686 fact1688 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1690 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ fact1689 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1691 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic37 _ _ _ fact1690 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1692 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1693 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic7 _ _ _ fact1686 fact1688 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1694 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ fact1693 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1695 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic37 _ _ _ fact1694 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1696 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact107 Shared03.fact452 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1697 : ¬(CompactSpace (sp25)) :=
  propLogic37 _ _ _ fact1622 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1698 : LocallyCompactSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact121 fact1627 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1699 : ¬(PrespectralSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact103 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1700 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact100 fact1633 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1701 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact123 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1702 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact134 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1703 : ¬(Finite (sp25)) :=
  propLogic39 _ _ _ Shared03.fact115 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1704 : Countable (sp25) :=
  propLogic72 _ _ _ Shared03.fact109 Shared03.fact453 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1705 : FirstCountableTopology (sp25) :=
  propLogic72 _ _ _ Shared03.fact118 fact1667 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1706 : SecondCountableTopology (sp25) :=
  propLogic72 _ _ _ Shared03.fact124 fact1672 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1707 : BaireSpace (OnePoint ℕ) :=
  propLogic19 _ _ Shared03.fact1132 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1708 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic94 _ _ _ fact1707 Shared03.fact1132 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1709 : BaireSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact98 fact1708 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1710 : T0Space (sp25) :=
  propLogic72 _ _ _ Shared03.fact130 Shared03.fact454 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1711 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1712 : ¬(T1Space (sp32)) :=
  propLogic39 _ _ _ Shared03.fact131 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1713 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact120 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1714 : ¬(T2Space (sp32)) :=
  propLogic39 _ _ _ Shared03.fact132 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1715 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact111 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1716 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact133 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1717 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact127 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1718 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic39 _ _ _ Shared03.fact96 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1719 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic37 _ _ _ fact1689 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1720 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1721 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic37 _ _ _ fact1693 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1722 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact107 Shared03.fact446 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1723 : CompactSpace (OnePoint ℕ) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1724 : CompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact102 fact1723 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1725 : LocallyCompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact121 fact1626 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1726 : ¬(PrespectralSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact103 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1727 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact100 fact1632 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1728 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact123 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1729 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic39 _ _ _ Shared03.fact134 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1730 : ¬(Finite (sp32)) :=
  propLogic39 _ _ _ Shared03.fact115 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1731 : Countable (sp32) :=
  propLogic72 _ _ _ Shared03.fact109 Shared03.fact448 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1732 : FirstCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact118 fact1666 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1733 : SecondCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact124 fact1671 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1734 : BaireSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact98 fact1707 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1735 : T0Space (sp32) :=
  propLogic72 _ _ _ Shared03.fact130 Shared03.fact451 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1736 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact664 («conditional_rule.sum-kc-space» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1737 : ¬(T2Space (sp3)) :=
  propLogic34 _ _ _ Shared03.fact673 («conditional_rule.sum-t2» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1738 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic29 _ _ _ fact1616 («conditional_rule.sum-well-filtered» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1739 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic29 _ _ _ fact1617 («conditional_rule.sum-sober» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1740 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic29 _ _ _ fact1618 («conditional_rule.sum-alexandrov» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1741 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic29 _ _ _ fact1619 («conditional_rule.sum-scott» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1742 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic29 _ _ _ fact1620 («conditional_rule.sum-b-space» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1743 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic29 _ _ _ fact1621 («conditional_rule.sum-c-space» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1744 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ _ fact1624 («conditional_rule.sum-compact» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1745 : LocallyCompactSpace (sp3) :=
  propLogic56 _ _ _ fact1629 Shared03.fact163 («conditional_rule.sum-locally-compact» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1746 : ¬(PrespectralSpace (sp3)) :=
  propLogic29 _ _ _ fact1631 («conditional_rule.sum-compact-open-basis» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1747 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact147 («conditional_rule.sum-coherent» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1748 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact200 («conditional_rule.sum-noetherian» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1749 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact675 («conditional_rule.sum-zero-dimensional» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1750 : ¬(Finite (sp3)) :=
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.sum-finite» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1751 : ¬(FirstCountableTopology (sp3)) :=
  propLogic29 _ _ _ fact1641 («conditional_rule.sum-first-countable» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1752 : ¬(SecondCountableTopology (sp3)) :=
  propLogic29 _ _ _ fact1642 («conditional_rule.sum-second-countable» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1753 : ¬(BaireSpace (sp3)) :=
  propLogic29 _ _ _ fact1643 («conditional_rule.sum-baire» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1754 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact229 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1755 : ¬(T1Space (sp0)) :=
  propLogic39 _ _ _ Shared00.fact239 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1756 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact203 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1757 : ¬(T2Space (sp0)) :=
  propLogic39 _ _ _ Shared00.fact240 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1758 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact192 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1759 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact244 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1760 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact227 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1761 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic39 _ _ _ Shared00.fact133 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1762 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact216 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1763 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact141 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1764 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact146 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1765 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact179 fact1696 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1766 : ¬(CompactSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact162 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1767 : LocallyCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact207 fact1698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1768 : ¬(PrespectralSpace (sp0)) :=
  propLogic37 _ _ _ fact1699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1769 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact156 fact1700 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1770 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact211 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1771 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic39 _ _ _ Shared00.fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1772 : ¬(Finite (sp0)) :=
  propLogic39 _ _ _ Shared00.fact195 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1773 : Countable (sp0) :=
  propLogic72 _ _ _ Shared00.fact187 fact1704 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1774 : ¬(FirstCountableTopology (sp0)) :=
  propLogic39 _ _ _ Shared00.fact200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1775 : ¬(SecondCountableTopology (sp0)) :=
  propLogic39 _ _ _ Shared00.fact221 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1776 : BaireSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact142 fact1709 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1777 : T0Space (sp0) :=
  propLogic72 _ _ _ Shared00.fact238 fact1710 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp25)))
private theorem fact1778 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1779 : ¬(T1Space (sp1)) :=
  propLogic39 _ _ _ Shared01.fact90 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1780 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1781 : ¬(T2Space (sp1)) :=
  propLogic39 _ _ _ Shared01.fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1782 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact52 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1783 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact93 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1784 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact79 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1785 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic39 _ _ _ Shared01.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1786 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact71 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1787 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1788 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1789 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic72 _ _ _ Shared01.fact41 fact1722 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1790 : CompactSpace (sp1) :=
  propLogic72 _ _ _ Shared01.fact28 fact1724 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1791 : LocallyCompactSpace (sp1) :=
  propLogic72 _ _ _ Shared01.fact65 fact1725 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1792 : ¬(PrespectralSpace (sp1)) :=
  propLogic37 _ _ _ fact1726 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1793 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic72 _ _ _ Shared01.fact22 fact1727 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1794 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact68 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1795 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic39 _ _ _ Shared01.fact94 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1796 : ¬(Finite (sp1)) :=
  propLogic39 _ _ _ Shared01.fact56 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1797 : Countable (sp1) :=
  propLogic72 _ _ _ Shared01.fact49 fact1731 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1798 : ¬(FirstCountableTopology (sp1)) :=
  propLogic39 _ _ _ Shared01.fact59 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1799 : ¬(SecondCountableTopology (sp1)) :=
  propLogic39 _ _ _ Shared01.fact75 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1800 : BaireSpace (sp1) :=
  propLogic72 _ _ _ Shared01.fact12 fact1734 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
private theorem fact1801 : T0Space (sp1) :=
  propLogic72 _ _ _ Shared01.fact89 fact1735 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp32)))
-- 10000000000010000000000: sum(opc-rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact2, fact3, fact4, fact6, fact7, fact8, fact9, fact12, fact14, fact19, fact20, fact22, fact24, fact26, fact28, fact29, fact31, fact34, fact36, fact37, fact38, fact39, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4097 : Nat).testBit i.val) :=
  Core.mk_realises 4097 (dec_true fact2) (dec_false fact3) (dec_false fact4) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact12) (dec_false fact14) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_false fact34) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4097 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact43, realises15⟩
-- 10001000000010000000000: sum(opc-rationals, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact44, fact45, fact46, fact47, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4113 : Nat).testBit i.val) :=
  Core.mk_realises 4113 (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4113 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact68, realises17⟩
-- 11001000000010000000000: sum(opc-rationals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4115 : Nat).testBit i.val) :=
  Core.mk_realises 4115 (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4115 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact92, realises18⟩
-- 00001110000010000000000: sum(spec-reals, product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact93, fact94, fact98, fact100, fact102, fact105, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208 : Nat).testBit i.val) :=
  Core.mk_realises 4208 (dec_false fact93) (dec_false fact94) (dec_false fact98) (dec_false fact100) (dec_true fact102) (dec_true fact105) (dec_true fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_true fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact142, realises21⟩
-- 10001110000010000000000: open-extension(product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact144, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4209 : Nat).testBit i.val) :=
  Core.mk_realises 4209 (dec_true fact144) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact168, realises22⟩
-- 11001110000010000000000: product(opc-rationals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact143, fact169, fact97, fact99, fact101, fact104, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true fact143) (dec_true fact169) (dec_false fact97) (dec_false fact99) (dec_true fact101) (dec_true fact104) (dec_true fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_true fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact141, realises23⟩
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared00.fact1392, Shared00.fact1403, fact170, fact171, Shared00.fact1387, fact172, fact173, fact174, fact175, fact176, fact177, Shared00.fact1380, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true Shared00.fact1392) (dec_false Shared00.fact1403) (dec_false fact170) (dec_false fact171) (dec_true Shared00.fact1387) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true Shared00.fact1380) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared00.fact1396, realises30⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact190, fact192, fact194, fact196, fact198, fact200, fact202, fact203, fact204, fact205, fact206, fact208, fact209, fact211, fact212, fact214, fact215, fact216, fact217, fact218, fact220, fact222, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact190) (dec_true fact192) (dec_false fact194) (dec_false fact196) (dec_true fact198) (dec_true fact200) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_false fact212) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact226, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact227, fact228, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact227) (dec_true fact228) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact252, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact276, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact300, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact324, realises83⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact348, realises93⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact372, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact373, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact373) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact399, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact423, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact447, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact471, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact472, fact473, fact474, fact475, fact477, fact479, fact481, fact482, fact485, fact487, fact489, fact491, fact493, fact495, fact497, fact499, fact501, fact502, fact503, fact505, fact507, fact509, fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact477) (dec_true fact479) (dec_true fact481) (dec_false fact482) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_true fact493) (dec_false fact495) (dec_false fact497) (dec_false fact499) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact505) (dec_false fact507) (dec_false fact509) (dec_false fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact513, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact514, fact515, fact516, fact517, fact476, fact478, fact480, fact518, fact484, fact486, fact488, fact490, fact492, fact494, fact496, fact498, fact500, fact519, fact520, fact504, fact506, fact508, fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact476) (dec_true fact478) (dec_true fact480) (dec_false fact518) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_true fact492) (dec_false fact494) (dec_false fact496) (dec_false fact498) (dec_false fact500) (dec_false fact519) (dec_false fact520) (dec_true fact504) (dec_false fact506) (dec_false fact508) (dec_false fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact512, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true fact521) (dec_true fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_true fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact544, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact189, fact191, fact193, fact195, fact197, fact199, fact201, fact545, fact546, fact547, fact548, fact207, fact549, fact210, fact550, fact213, fact551, fact552, fact553, fact554, fact219, fact221, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact189) (dec_true fact191) (dec_false fact193) (dec_false fact195) (dec_true fact197) (dec_true fact199) (dec_false fact201) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact207) (dec_false fact549) (dec_false fact210) (dec_false fact550) (dec_true fact213) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_false fact219) (dec_false fact221) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact225, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact563, fact565, fact568, fact569, fact574, fact575, fact577, fact579, fact580, fact584, fact585, fact589, fact590, fact591, fact592, fact593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_true fact561) (dec_false fact563) (dec_false fact565) (dec_false fact568) (dec_false fact569) (dec_false fact574) (dec_false fact575) (dec_false fact577) (dec_false fact579) (dec_true fact580) (dec_false fact584) (dec_false fact585) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact594, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact595) (dec_true fact596) (dec_true fact597) (dec_false fact598) (dec_true fact599) (dec_true fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact618, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact642, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact644, fact646, fact647, fact648, fact650, fact652, fact654, fact656, fact658, fact660, fact662, fact664, fact665, fact667, fact669, fact671, fact673, fact674, fact676, fact678, fact680, fact682, fact684⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact644) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_true fact650) (dec_false fact652) (dec_false fact654) (dec_false fact656) (dec_false fact658) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_true fact665) (dec_false fact667) (dec_false fact669) (dec_true fact671) (dec_false fact673) (dec_false fact674) (dec_false fact676) (dec_true fact678) (dec_false fact680) (dec_false fact682) (dec_false fact684)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact686, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact643, fact687, fact688, fact689, fact649, fact651, fact653, fact655, fact657, fact659, fact661, fact663, fact690, fact666, fact668, fact670, fact672, fact691, fact675, fact677, fact679, fact681, fact683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact643) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_true fact649) (dec_false fact651) (dec_false fact653) (dec_false fact655) (dec_false fact657) (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_true fact690) (dec_false fact666) (dec_false fact668) (dec_true fact670) (dec_false fact672) (dec_false fact691) (dec_false fact675) (dec_true fact677) (dec_false fact679) (dec_false fact681) (dec_false fact683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact685, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact715, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact739, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact763, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨fact1, fact0, fact229, fact5, fact48, fact103, fact106, fact11, fact13, fact18, fact17, fact21, fact23, fact25, fact27, fact243, fact30, fact33, fact35, fact15, fact10, fact16, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true fact1) (dec_true fact0) (dec_true fact229) (dec_false fact5) (dec_true fact48) (dec_true fact103) (dec_true fact106) (dec_false fact11) (dec_false fact13) (dec_false fact18) (dec_false fact17) (dec_false fact21) (dec_true fact23) (dec_false fact25) (dec_false fact27) (dec_true fact243) (dec_false fact30) (dec_false fact33) (dec_false fact35) (dec_true fact15) (dec_false fact10) (dec_false fact16) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, fact42, realises192⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_true fact776) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact787, realises317⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_true fact809) (dec_false fact810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact811, realises343⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact835, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact837, fact840, fact841, fact842, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact852, fact854, fact856, fact858, fact860, fact862, fact863, fact864, fact865, fact866, fact867, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact837) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact852) (dec_true fact854) (dec_false fact856) (dec_false fact858) (dec_false fact860) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact871, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact873, fact875, fact876, fact877, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact887, fact889, fact891, fact893, fact895, fact897, fact898, fact899, fact900, fact901, fact902, fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact873) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact887) (dec_true fact889) (dec_false fact891) (dec_false fact893) (dec_false fact895) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact906, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact907, fact908, fact910, fact912, fact913, fact915, fact917, fact919, fact921, fact923, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact933, fact935, fact937, fact939, fact941, fact942⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact907) (dec_false fact908) (dec_false fact910) (dec_false fact912) (dec_true fact913) (dec_true fact915) (dec_true fact917) (dec_false fact919) (dec_false fact921) (dec_false fact923) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact933) (dec_false fact935) (dec_false fact937) (dec_false fact939) (dec_false fact941) (dec_true fact942)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact943, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact872, fact874, fact909, fact911, fact878, fact914, fact916, fact918, fact920, fact922, fact924, fact886, fact888, fact890, fact892, fact894, fact896, fact932, fact934, fact936, fact938, fact940, fact903⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact872) (dec_true fact874) (dec_false fact909) (dec_false fact911) (dec_true fact878) (dec_true fact914) (dec_true fact916) (dec_false fact918) (dec_false fact920) (dec_false fact922) (dec_false fact924) (dec_false fact886) (dec_true fact888) (dec_false fact890) (dec_false fact892) (dec_false fact894) (dec_false fact896) (dec_false fact932) (dec_false fact934) (dec_false fact936) (dec_false fact938) (dec_false fact940) (dec_true fact903)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact905, realises522⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_true fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact967, realises589⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact978, fact979, fact981, fact988, fact990, fact994, fact996, fact999, fact1001, fact1007, fact1008, fact1013, fact1014, fact1016, fact1018, fact1020, fact1025, fact1028, fact1030, fact1031, fact1032, fact1033, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact978) (dec_true fact979) (dec_true fact981) (dec_false fact988) (dec_true fact990) (dec_true fact994) (dec_true fact996) (dec_false fact999) (dec_false fact1001) (dec_false fact1007) (dec_false fact1008) (dec_false fact1013) (dec_false fact1014) (dec_false fact1016) (dec_false fact1018) (dec_true fact1020) (dec_false fact1025) (dec_false fact1028) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1037, realises590⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1061, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1085, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_true fact1091) (dec_true fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1109, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1133, realises604⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1158, realises605⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1182, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1183, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1183) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1207, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1208, fact1209, fact1210, fact1211, fact1212, fact1214, fact1216, fact1217, fact1219, fact1221, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1233, fact1235, fact1237, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_true fact1214) (dec_true fact1216) (dec_false fact1217) (dec_false fact1219) (dec_false fact1221) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1233) (dec_false fact1235) (dec_false fact1237) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1239, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact836, fact839, fact1240, fact1241, fact843, fact1213, fact1215, fact1242, fact1218, fact1220, fact1222, fact851, fact853, fact855, fact857, fact859, fact861, fact1243, fact1244, fact1232, fact1234, fact1236, fact868⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact836) (dec_false fact839) (dec_false fact1240) (dec_false fact1241) (dec_true fact843) (dec_true fact1213) (dec_true fact1215) (dec_false fact1242) (dec_false fact1218) (dec_false fact1220) (dec_false fact1222) (dec_false fact851) (dec_true fact853) (dec_false fact855) (dec_false fact857) (dec_false fact859) (dec_false fact861) (dec_false fact1243) (dec_false fact1244) (dec_true fact1232) (dec_false fact1234) (dec_false fact1236) (dec_true fact868)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact870, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1268, realises692⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1292, realises712⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1316, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1340, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1364, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared01.fact410, Shared01.fact400, Shared01.fact406, Shared01.fact413, Shared01.fact401, Shared01.fact414, Shared01.fact409, fact562, fact564, fact567, fact566, fact573, Shared01.fact391, fact576, fact578, Shared01.fact390, fact583, Shared01.fact415, fact588, Shared01.fact399, Shared01.fact405, Shared01.fact408, Shared01.fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared01.fact410) (dec_true Shared01.fact400) (dec_false Shared01.fact406) (dec_false Shared01.fact413) (dec_true Shared01.fact401) (dec_true Shared01.fact414) (dec_true Shared01.fact409) (dec_false fact562) (dec_false fact564) (dec_false fact567) (dec_false fact566) (dec_false fact573) (dec_true Shared01.fact391) (dec_false fact576) (dec_false fact578) (dec_true Shared01.fact390) (dec_false fact583) (dec_false Shared01.fact415) (dec_false fact588) (dec_true Shared01.fact399) (dec_false Shared01.fact405) (dec_false Shared01.fact408) (dec_true Shared01.fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared01.fact412, realises724⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact977, fact976, fact980, fact987, fact989, fact993, fact995, fact998, fact1000, fact1006, fact1005, fact1012, fact1146, fact1015, fact1017, fact1019, fact1024, fact1027, fact1029, fact1002, fact997, fact1004, fact1034⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact977) (dec_true fact976) (dec_true fact980) (dec_false fact987) (dec_true fact989) (dec_true fact993) (dec_true fact995) (dec_false fact998) (dec_false fact1000) (dec_false fact1006) (dec_false fact1005) (dec_false fact1012) (dec_true fact1146) (dec_false fact1015) (dec_false fact1017) (dec_true fact1019) (dec_false fact1024) (dec_false fact1027) (dec_false fact1029) (dec_true fact1002) (dec_false fact997) (dec_false fact1004) (dec_true fact1034)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact1036, realises725⟩
-- 10000000000101000000101: sum(plane, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness757 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises757 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  Core.mk_realises 5253121 (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1386) (dec_true fact1387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow757 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1388, realises757⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1390, fact1392, fact1394, fact1396, Shared00.fact1571, Shared00.fact1583, Shared00.fact1579, fact1398, Shared00.fact1575, fact1400, fact1401, fact1403, Shared00.fact1569, fact1405, fact1407, Shared00.fact1565, fact1409, fact1411, fact1413, fact1415, Shared00.fact1573, Shared00.fact1577, Shared00.fact1563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1390) (dec_false fact1392) (dec_false fact1394) (dec_false fact1396) (dec_false Shared00.fact1571) (dec_false Shared00.fact1583) (dec_false Shared00.fact1579) (dec_false fact1398) (dec_true Shared00.fact1575) (dec_false fact1400) (dec_false fact1401) (dec_true fact1403) (dec_true Shared00.fact1569) (dec_true fact1405) (dec_false fact1407) (dec_false Shared00.fact1565) (dec_false fact1409) (dec_false fact1411) (dec_false fact1413) (dec_false fact1415) (dec_true Shared00.fact1573) (dec_false Shared00.fact1577) (dec_true Shared00.fact1563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared00.fact1581, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1389, fact1391, fact1393, fact1395, Shared02.fact1227, Shared02.fact1233, Shared02.fact1231, fact1397, Shared02.fact1229, fact1399, fact1416, fact1402, Shared02.fact1226, fact1404, fact1406, Shared02.fact1225, fact1408, fact1410, fact1412, fact1414, Shared02.fact1228, Shared02.fact1230, Shared02.fact1224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1389) (dec_false fact1391) (dec_false fact1393) (dec_false fact1395) (dec_false Shared02.fact1227) (dec_false Shared02.fact1233) (dec_false Shared02.fact1231) (dec_false fact1397) (dec_true Shared02.fact1229) (dec_false fact1399) (dec_true fact1416) (dec_true fact1402) (dec_true Shared02.fact1226) (dec_true fact1404) (dec_false fact1406) (dec_false Shared02.fact1225) (dec_false fact1408) (dec_false fact1410) (dec_false fact1412) (dec_false fact1414) (dec_true Shared02.fact1228) (dec_false Shared02.fact1230) (dec_true Shared02.fact1224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared02.fact1232, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_false fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1440, realises802⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_true fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_false fact1462) (dec_true fact1463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1464, realises826⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1465, fact1466, fact1467, fact1468, Shared02.fact1362, Shared02.fact1375, Shared02.fact1371, fact1469, Shared02.fact1367, fact1470, fact1471, fact1472, Shared02.fact1360, fact1473, fact1474, Shared02.fact1358, fact1475, fact1476, fact1477, fact1478, Shared02.fact1364, Shared02.fact1369, Shared02.fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false Shared02.fact1362) (dec_false Shared02.fact1375) (dec_false Shared02.fact1371) (dec_false fact1469) (dec_true Shared02.fact1367) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true Shared02.fact1360) (dec_true fact1473) (dec_false fact1474) (dec_true Shared02.fact1358) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true Shared02.fact1364) (dec_false Shared02.fact1369) (dec_true Shared02.fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, Shared02.fact1373, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false fact1493) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_false fact1500) (dec_true fact1501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1502, realises847⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1506, fact1511, fact1517, fact1515, fact1518, fact1520, fact1519, fact1505, fact1523, fact1521, fact1522, fact1525, fact1528, fact1524, fact1529, fact1530, fact1531, fact1536, fact1513, fact1509, fact1512, fact1537, fact1538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1506) (dec_false fact1511) (dec_false fact1517) (dec_false fact1515) (dec_true fact1518) (dec_true fact1520) (dec_true fact1519) (dec_true fact1505) (dec_true fact1523) (dec_true fact1521) (dec_true fact1522) (dec_true fact1525) (dec_false fact1528) (dec_true fact1524) (dec_true fact1529) (dec_true fact1530) (dec_false fact1531) (dec_false fact1536) (dec_false fact1513) (dec_false fact1509) (dec_true fact1512) (dec_false fact1537) (dec_true fact1538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1504, realises862⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1539, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1539) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1563, realises906⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1587, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared03.fact1274, Shared01.fact638, Shared01.fact611, Shared01.fact610, Shared03.fact1256, Shared01.fact639, Shared01.fact634, Shared03.fact1225, Shared03.fact1268, Shared03.fact1233, Shared03.fact1237, Shared03.fact1248, Shared03.fact1241, Shared01.fact627, Shared03.fact1243, Shared01.fact612, Shared03.fact1265, Shared01.fact640, Shared03.fact1260, Shared03.fact1253, Shared01.fact626, Shared01.fact632, Shared01.fact606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared03.fact1274) (dec_true Shared01.fact638) (dec_true Shared01.fact611) (dec_true Shared01.fact610) (dec_true Shared03.fact1256) (dec_true Shared01.fact639) (dec_true Shared01.fact634) (dec_false Shared03.fact1225) (dec_false Shared03.fact1268) (dec_false Shared03.fact1233) (dec_false Shared03.fact1237) (dec_true Shared03.fact1248) (dec_false Shared03.fact1241) (dec_true Shared01.fact627) (dec_false Shared03.fact1243) (dec_true Shared01.fact612) (dec_false Shared03.fact1265) (dec_false Shared01.fact640) (dec_false Shared03.fact1260) (dec_false Shared03.fact1253) (dec_true Shared01.fact626) (dec_true Shared01.fact632) (dec_true Shared01.fact606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared03.fact1278, realises972⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601) (dec_false fact1602) (dec_true fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1611, realises983⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact1374, fact1613, fact1614, fact1615, Shared03.fact1373, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, Shared03.fact1371, fact1624, fact1629, fact1631, fact1635, fact1638, fact1639, fact1640, Shared03.fact1372, fact1641, fact1642, fact1643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false Shared03.fact1374) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false Shared03.fact1373) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true Shared03.fact1371) (dec_false fact1624) (dec_true fact1629) (dec_false fact1631) (dec_true fact1635) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true Shared03.fact1372) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1375, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1669, fact1674, fact1675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1656) (dec_true fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_true fact1669) (dec_true fact1674) (dec_false fact1675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1676, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1691, fact1692, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1691) (dec_false fact1692) (dec_false fact1695) (dec_true fact1696) (dec_false fact1697) (dec_true fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1710, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_true fact1724) (dec_true fact1725) (dec_false fact1726) (dec_true fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_true fact1731) (dec_true fact1732) (dec_true fact1733) (dec_true fact1734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1735, realises1132⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨Shared01.fact1357, Shared01.fact1367, fact1736, fact1737, Shared01.fact1354, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, Shared01.fact1346, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, Shared01.fact1351, fact1751, fact1752, fact1753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false Shared01.fact1357) (dec_false Shared01.fact1367) (dec_false fact1736) (dec_false fact1737) (dec_false Shared01.fact1354) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_true Shared01.fact1346) (dec_false fact1744) (dec_true fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_true Shared01.fact1351) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, Shared01.fact1362, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765) (dec_false fact1766) (dec_true fact1767) (dec_false fact1768) (dec_true fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_true fact1773) (dec_false fact1774) (dec_false fact1775) (dec_true fact1776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1777, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_true fact1790) (dec_true fact1791) (dec_false fact1792) (dec_true fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_true fact1797) (dec_false fact1798) (dec_false fact1799) (dec_true fact1800)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1801, realises1147⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
