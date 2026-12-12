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
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp12 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp15 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp16 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp17 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp18 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp20 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp21 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp22 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp24 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp25 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp26 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp30 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp31 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp32 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp33 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp34 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp35 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp36 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp38 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp39 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp41 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp42 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp43 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp44 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp45 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp49 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp50 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp51 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp52 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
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
private noncomputable abbrev sp66 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp67 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : T1Space (OnePoint ℚ) :=
  propLogic48 _ _ Shared03.fact783 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
private theorem fact2 : TopologyByExample.TDSpace (sp36) :=
  propLogic28 _ _ _ fact1 Shared01.fact946 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T1Space (sp36)) :=
  propLogic23 _ _ _ Shared01.fact949 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic23 _ _ _ Shared01.fact941 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic50 _ _ _ Shared03.fact776 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
private theorem fact6 : ¬(T2Space (sp36)) :=
  propLogic26 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic23 _ _ _ Shared01.fact935 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic23 _ _ _ Shared01.fact952 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic23 _ _ _ Shared01.fact945 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact11 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic26 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic11 _ _ _ fact1 fact11 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic26 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
private theorem fact16 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact17 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic5 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
private theorem fact18 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic26 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic26 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic49 _ _ _ _ _ _ _ _ _ _ Shared03.fact775 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact22 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared03.fact777 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact23 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic10 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact24 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic26 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : CompactSpace (OnePoint ℚ) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
private theorem fact26 : CompactSpace (sp36) :=
  propLogic28 _ _ _ fact25 Shared01.fact925 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic26 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact29 : ¬(PrespectralSpace (sp36)) :=
  propLogic26 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic23 _ _ _ Shared01.fact923 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic31 _ _ Shared03.fact817 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℚ)))
private theorem fact32 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic26 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic47 _ _ _ _ Shared03.fact783 Shared03.fact776 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
private theorem fact34 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
private theorem fact35 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic26 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(Finite (OnePoint ℚ)) :=
  propLogic52 _ _ Shared03.fact815 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
private theorem fact37 : ¬(Finite (sp36)) :=
  propLogic26 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(Countable (sp36)) :=
  propLogic23 _ _ _ Shared01.fact934 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(FirstCountableTopology (sp36)) :=
  propLogic26 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(SecondCountableTopology (sp36)) :=
  propLogic26 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared03.fact778 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact42 : ¬(BaireSpace (sp36)) :=
  propLogic26 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : T0Space (OnePoint ℚ) :=
  propLogic48 _ _ Shared03.fact792 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
private theorem fact44 : T0Space (sp36) :=
  propLogic28 _ _ _ fact43 Shared01.fact948 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : TopologyByExample.TDSpace (sp33) :=
  propLogic29 _ _ _ fact1 Shared00.fact623 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(T1Space (sp33)) :=
  propLogic24 _ _ _ Shared00.fact626 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic24 _ _ _ Shared00.fact619 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : ¬(T2Space (sp33)) :=
  propLogic21 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact49 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
private theorem fact50 : TopologyByExample.DSpace (sp33) :=
  propLogic29 _ _ _ fact49 Shared00.fact617 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact51 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic24 _ _ _ Shared00.fact628 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact52 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic24 _ _ _ Shared00.fact621 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact53 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic21 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact54 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic21 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact55 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic21 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact56 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic21 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact57 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact58 : CompactSpace (sp33) :=
  propLogic29 _ _ _ fact25 Shared00.fact612 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact59 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact60 : ¬(PrespectralSpace (sp33)) :=
  propLogic21 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact61 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic24 _ _ _ Shared00.fact610 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact62 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic21 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact64 : ¬(Finite (sp33)) :=
  propLogic21 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact65 : ¬(Countable (sp33)) :=
  propLogic24 _ _ _ Shared00.fact616 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact66 : ¬(FirstCountableTopology (sp33)) :=
  propLogic21 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact67 : ¬(SecondCountableTopology (sp33)) :=
  propLogic21 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact68 : ¬(BaireSpace (sp33)) :=
  propLogic21 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact69 : T0Space (sp33) :=
  propLogic29 _ _ _ fact43 Shared00.fact624 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact70 : TopologyByExample.TDSpace (sp39) :=
  propLogic29 _ _ _ fact1 Shared03.fact650 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T1Space (sp39) :=
  propLogic29 _ _ _ fact0 Shared03.fact653 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact640 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact73 : ¬(T2Space (sp39)) :=
  propLogic21 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact74 : TopologyByExample.DSpace (sp39) :=
  propLogic29 _ _ _ fact49 Shared03.fact636 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact75 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact655 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact648 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic21 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic21 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic21 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic21 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : CompactSpace (sp39) :=
  propLogic29 _ _ _ fact25 Shared03.fact626 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : ¬(PrespectralSpace (sp39)) :=
  propLogic21 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact624 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic21 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact88 : ¬(Finite (sp39)) :=
  propLogic21 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact89 : ¬(Countable (sp39)) :=
  propLogic24 _ _ _ Shared03.fact633 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact90 : ¬(FirstCountableTopology (sp39)) :=
  propLogic21 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact91 : ¬(SecondCountableTopology (sp39)) :=
  propLogic21 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact92 : ¬(BaireSpace (sp39)) :=
  propLogic21 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : T0Space (sp39) :=
  propLogic29 _ _ _ fact43 Shared03.fact652 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact94 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic21 _ _ _ Shared03.fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact95 : ¬(T1Space (sp22)) :=
  propLogic21 _ _ _ Shared02.fact685 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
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
  propLogic88 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic24 _ _ _ fact98 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact100 : ¬(T2Space (sp54)) :=
  have _h199 : Nonempty (OnePoint ℚ) := condition96
  have _h200 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact101 : ¬(T2Space (sp22)) :=
  propLogic24 _ _ _ fact100 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact102 : TopologyByExample.DSpace (sp54) :=
  propLogic27 _ _ _ fact49 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact103 : TopologyByExample.DSpace (sp22) :=
  propLogic29 _ _ _ Shared02.fact669 fact102 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact104 : TopologyByExample.SoberSpace (sp54) :=
  propLogic27 _ _ _ fact21 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic29 _ _ _ Shared02.fact576 fact105 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact107 : TopologyByExample.SoberSpace (sp22) :=
  propLogic29 _ _ _ Shared02.fact575 fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h217 : Nonempty (OnePoint ℚ) := condition96
  have _h218 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact109 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic24 _ _ _ fact108 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact110 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h223 : Nonempty (OnePoint ℚ) := condition96
  have _h224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic74 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact111 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic24 _ _ _ fact110 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact112 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h229 : Nonempty (OnePoint ℚ) := condition96
  have _h230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic24 _ _ _ fact112 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h235 : Nonempty (OnePoint ℚ) := condition96
  have _h236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic24 _ _ _ fact114 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  have _h241 : Nonempty (OnePoint ℚ) := condition96
  have _h242 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic22 _ _ _ fact23 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic24 _ _ _ fact116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact118 : CompactSpace (sp54) :=
  propLogic27 _ _ _ fact25 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact119 : CompactSpace (sp22) :=
  propLogic29 _ _ _ Shared03.fact695 fact118 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact120 : ¬(LocallyCompactSpace (sp54)) :=
  have _h251 : Nonempty (OnePoint ℚ) := condition96
  have _h252 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic56 _ _ _ fact22 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact121 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic24 _ _ _ fact120 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact122 : ¬(PrespectralSpace (sp54)) :=
  have _h257 : Nonempty (OnePoint ℚ) := condition96
  have _h258 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic22 _ _ _ fact28 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact123 : ¬(PrespectralSpace (sp22)) :=
  propLogic24 _ _ _ fact122 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact124 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h263 : Nonempty (OnePoint ℚ) := condition96
  have _h264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic25 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic24 _ _ _ fact124 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h269 : Nonempty (OnePoint ℚ) := condition96
  have _h270 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact127 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic24 _ _ _ fact126 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact128 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h275 : Nonempty (OnePoint ℚ) := condition96
  have _h276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact129 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic24 _ _ _ fact128 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact130 : ¬(Finite (sp54)) :=
  have _h281 : Nonempty (OnePoint ℚ) := condition96
  have _h282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact131 : ¬(Finite (sp22)) :=
  propLogic24 _ _ _ fact130 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact132 : ¬(Countable (sp54)) :=
  have _h287 : Nonempty (OnePoint ℚ) := condition96
  have _h288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact133 : ¬(Countable (sp22)) :=
  propLogic24 _ _ _ fact132 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact134 : ¬(FirstCountableTopology (sp54)) :=
  have _h293 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact135 : ¬(FirstCountableTopology (sp22)) :=
  propLogic24 _ _ _ fact134 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact136 : ¬(SecondCountableTopology (sp54)) :=
  have _h298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact137 : ¬(SecondCountableTopology (sp22)) :=
  propLogic24 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact138 : ¬(BaireSpace (sp54)) :=
  have _h303 : Nonempty (OnePoint ℚ) := condition96
  have _h304 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic55 _ _ _ _ _ _ _ fact41 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact139 : ¬(BaireSpace (sp22)) :=
  propLogic24 _ _ _ fact138 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact140 : T0Space (sp54) :=
  propLogic27 _ _ _ fact43 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact141 : T0Space (sp22) :=
  propLogic29 _ _ _ Shared03.fact721 fact140 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp54)))
private theorem fact142 : TopologyByExample.TDSpace (sp54) :=
  propLogic27 _ _ _ fact1 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact143 : TopologyByExample.TDSpace (sp27) :=
  propLogic15 _ _ fact142 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition144 : Nonempty (sp54) := by
  have h317 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h317
  have h318 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h318
  have h316 : Nonempty (sp54) := inferInstance
  exact h316
private theorem fact145 : ¬(T1Space (sp27)) :=
  have _h319 : Nonempty (sp54) := condition144
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact146 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h322 : Nonempty (sp54) := condition144
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact147 : ¬(T2Space (sp27)) :=
  have _h325 : Nonempty (sp54) := condition144
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact148 : TopologyByExample.DSpace (sp27) :=
  propLogic15 _ _ fact102 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact149 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic15 _ _ fact105 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact150 : TopologyByExample.SoberSpace (sp27) :=
  propLogic15 _ _ fact104 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact151 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic13 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic13 _ _ fact110 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact153 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic13 _ _ fact112 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact154 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic13 _ _ fact114 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact155 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic13 _ _ fact116 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact156 : CompactSpace (sp27) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact157 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic13 _ _ fact120 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact158 : ¬(PrespectralSpace (sp27)) :=
  propLogic13 _ _ fact122 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact159 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic13 _ _ fact124 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact160 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic13 _ _ fact126 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h354 : Nonempty (sp54) := condition144
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact162 : ¬(Finite (sp27)) :=
  propLogic13 _ _ fact130 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact163 : ¬(Countable (sp27)) :=
  propLogic13 _ _ fact132 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact164 : ¬(FirstCountableTopology (sp27)) :=
  propLogic13 _ _ fact134 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact165 : ¬(SecondCountableTopology (sp27)) :=
  propLogic13 _ _ fact136 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact166 : ¬(BaireSpace (sp27)) :=
  propLogic13 _ _ fact138 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact167 : T0Space (sp27) :=
  propLogic15 _ _ fact140 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact168 : T1Space (sp54) :=
  propLogic27 _ _ _ fact0 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : TopologyByExample.TDSpace (sp19) :=
  propLogic67 _ _ _ Shared00.fact395 Shared00.fact301 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : TopologyByExample.TDSpace (sp15) :=
  propLogic29 _ _ _ Shared02.fact491 fact169 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact171 : T1Space (sp19) :=
  propLogic67 _ _ _ Shared00.fact389 Shared00.fact268 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : T1Space (sp15) :=
  propLogic29 _ _ _ Shared02.fact494 fact171 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact173 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic22 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact174 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic24 _ _ _ fact173 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact175 : ¬(T2Space (sp19)) :=
  propLogic30 _ _ _ Shared00.fact306 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact176 : ¬(T2Space (sp15)) :=
  propLogic24 _ _ _ fact175 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact177 : TopologyByExample.DSpace (sp19) :=
  propLogic67 _ _ _ Shared00.fact390 Shared00.fact295 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact178 : TopologyByExample.DSpace (sp15) :=
  propLogic29 _ _ _ Shared02.fact477 fact177 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact179 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic67 _ _ _ Shared00.fact398 Shared00.fact293 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact180 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic29 _ _ _ Shared02.fact495 fact179 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact304 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact182 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic24 _ _ _ fact181 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact183 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic21 _ _ _ Shared02.fact449 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact487 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact456 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact465 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact187 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact294 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact188 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic24 _ _ _ fact187 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact189 : ¬(CompactSpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact469 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact190 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact273 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact191 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic24 _ _ _ fact190 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact192 : ¬(PrespectralSpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact470 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic67 _ _ _ Shared00.fact385 Shared00.fact287 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact194 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic29 _ _ _ Shared02.fact468 fact193 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact485 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact496 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact197 : ¬(Finite (sp15)) :=
  propLogic21 _ _ _ Shared02.fact479 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact198 : ¬(Countable (sp15)) :=
  propLogic21 _ _ _ Shared02.fact475 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact199 : ¬(FirstCountableTopology (sp19)) :=
  propLogic30 _ _ _ Shared00.fact299 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact200 : ¬(FirstCountableTopology (sp15)) :=
  propLogic24 _ _ _ fact199 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact201 : ¬(SecondCountableTopology (sp19)) :=
  propLogic30 _ _ _ Shared00.fact303 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact202 : ¬(SecondCountableTopology (sp15)) :=
  propLogic24 _ _ _ fact201 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact203 : ¬(BaireSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact285 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact204 : ¬(BaireSpace (sp15)) :=
  propLogic24 _ _ _ fact203 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact205 : T0Space (sp19) :=
  propLogic67 _ _ _ Shared00.fact396 Shared00.fact305 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact206 : T0Space (sp15) :=
  propLogic29 _ _ _ Shared02.fact493 fact205 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact207 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact491 fact1 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact208 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact494 fact0 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact209 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact775 Shared03.fact816 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact210 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact467 fact209 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact211 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact212 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact477 fact49 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact213 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic51 _ _ _ _ _ _ _ _ _ _ Shared03.fact775 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact214 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact495 fact213 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact215 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact490 fact21 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact216 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact218 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact219 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact220 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact221 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic26 _ _ _ Shared02.fact469 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact222 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact223 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact224 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ Shared03.fact775 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact225 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact468 fact224 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact226 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact227 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact228 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact36 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact229 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic26 _ _ _ Shared02.fact475 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact230 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact231 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact232 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact41 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact233 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared02.fact493 fact43 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact234 : TopologyByExample.TDSpace (sp48) :=
  propLogic67 _ _ _ fact1 Shared02.fact554 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact235 : ¬(T1Space (sp48)) :=
  propLogic30 _ _ _ Shared03.fact565 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact236 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact555 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact237 : ¬(T2Space (sp48)) :=
  propLogic30 _ _ _ Shared03.fact567 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact238 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact544 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact239 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact554 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact240 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact561 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact241 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic22 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact242 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact546 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact243 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic22 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact244 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic22 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact245 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic22 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact246 : CompactSpace (sp48) :=
  propLogic67 _ _ _ fact25 Shared03.fact532 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact247 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic22 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact248 : ¬(PrespectralSpace (sp48)) :=
  propLogic22 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact249 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic67 _ _ _ fact224 Shared00.fact216 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact250 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic22 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact575 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact252 : ¬(Finite (sp48)) :=
  propLogic30 _ _ _ Shared03.fact547 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact253 : ¬(Countable (sp48)) :=
  propLogic30 _ _ _ Shared03.fact542 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact254 : ¬(FirstCountableTopology (sp48)) :=
  propLogic22 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact255 : ¬(SecondCountableTopology (sp48)) :=
  propLogic30 _ _ _ Shared03.fact559 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact256 : ¬(BaireSpace (sp48)) :=
  propLogic22 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact257 : T0Space (sp48) :=
  propLogic67 _ _ _ fact43 Shared03.fact553 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact258 : TopologyByExample.TDSpace (sp68) :=
  propLogic28 _ _ _ fact1 Shared03.fact649 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact259 : T1Space (sp68) :=
  propLogic28 _ _ _ fact0 Shared03.fact634 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact260 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic23 _ _ _ Shared01.fact736 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact261 : ¬(T2Space (sp68)) :=
  propLogic23 _ _ _ Shared01.fact750 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact262 : TopologyByExample.DSpace (sp68) :=
  propLogic28 _ _ _ fact49 Shared03.fact635 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact263 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic23 _ _ _ Shared03.fact646 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact264 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic23 _ _ _ Shared03.fact647 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact265 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic23 _ _ _ Shared01.fact694 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact266 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic23 _ _ _ Shared01.fact740 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic23 _ _ _ Shared01.fact703 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact268 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic23 _ _ _ Shared01.fact702 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact269 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic26 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact270 : CompactSpace (sp68) :=
  propLogic28 _ _ _ fact25 Shared03.fact625 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact271 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic26 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact272 : ¬(PrespectralSpace (sp68)) :=
  propLogic26 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact273 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic28 _ _ _ fact224 Shared00.fact251 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact274 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic26 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic23 _ _ _ Shared01.fact754 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact276 : ¬(Finite (sp68)) :=
  propLogic23 _ _ _ Shared01.fact733 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact277 : ¬(Countable (sp68)) :=
  propLogic23 _ _ _ Shared01.fact727 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact278 : ¬(FirstCountableTopology (sp68)) :=
  propLogic23 _ _ _ Shared03.fact638 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact279 : ¬(SecondCountableTopology (sp68)) :=
  propLogic23 _ _ _ Shared03.fact644 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact280 : ¬(BaireSpace (sp68)) :=
  propLogic26 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact281 : T0Space (sp68) :=
  propLogic28 _ _ _ fact43 Shared03.fact651 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact282 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact283 : ¬(T1Space (sp60)) :=
  propLogic26 _ _ _ Shared02.fact685 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact284 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic26 _ _ _ Shared00.fact725 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact285 : ¬(T2Space (sp60)) :=
  propLogic23 _ _ _ fact5 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact286 : TopologyByExample.DSpace (sp60) :=
  propLogic28 _ _ _ Shared02.fact669 fact49 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact287 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic28 _ _ _ Shared02.fact576 fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact288 : TopologyByExample.SoberSpace (sp60) :=
  propLogic28 _ _ _ Shared02.fact575 fact21 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact289 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic23 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic23 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact291 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic23 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact292 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic23 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact293 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic23 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact294 : CompactSpace (sp60) :=
  propLogic28 _ _ _ Shared03.fact695 fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact295 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic23 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact296 : ¬(PrespectralSpace (sp60)) :=
  propLogic23 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact297 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic28 _ _ _ Shared00.fact739 fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact298 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic23 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic23 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact300 : ¬(Finite (sp60)) :=
  propLogic23 _ _ _ fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact301 : ¬(Countable (sp60)) :=
  propLogic26 _ _ _ Shared03.fact703 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact302 : ¬(FirstCountableTopology (sp60)) :=
  propLogic23 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact303 : ¬(SecondCountableTopology (sp60)) :=
  propLogic23 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact304 : ¬(BaireSpace (sp60)) :=
  propLogic23 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact305 : T0Space (sp60) :=
  propLogic28 _ _ _ Shared03.fact721 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact306 : TopologyByExample.TDSpace (sp28) :=
  propLogic28 _ _ _ fact1 Shared02.fact896 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(T1Space (sp28)) :=
  propLogic23 _ _ _ Shared02.fact899 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic23 _ _ _ Shared02.fact890 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact309 : ¬(T2Space (sp28)) :=
  propLogic26 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic23 _ _ _ Shared02.fact887 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic23 _ _ _ Shared02.fact901 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic23 _ _ _ Shared02.fact895 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic26 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic26 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic26 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic26 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic26 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : CompactSpace (sp28) :=
  propLogic28 _ _ _ fact25 Shared02.fact877 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic26 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(PrespectralSpace (sp28)) :=
  propLogic26 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic23 _ _ _ Shared02.fact875 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic26 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic26 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : ¬(Finite (sp28)) :=
  propLogic26 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : Countable (sp28) :=
  propLogic28 _ _ _ fact15 Shared02.fact886 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(FirstCountableTopology (sp28)) :=
  propLogic26 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : ¬(SecondCountableTopology (sp28)) :=
  propLogic26 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(BaireSpace (sp28)) :=
  propLogic26 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : T0Space (sp28) :=
  propLogic28 _ _ _ fact43 Shared02.fact898 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : TopologyByExample.TDSpace (sp32) :=
  propLogic29 _ _ _ fact1 Shared01.fact686 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact331 : ¬(T1Space (sp32)) :=
  propLogic24 _ _ _ Shared01.fact689 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic24 _ _ _ Shared01.fact679 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact333 : ¬(T2Space (sp32)) :=
  propLogic21 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact334 : TopologyByExample.DSpace (sp32) :=
  propLogic29 _ _ _ fact49 Shared01.fact676 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic24 _ _ _ Shared01.fact691 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic24 _ _ _ Shared01.fact685 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact337 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic21 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact338 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic21 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact339 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic21 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact340 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic21 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact341 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact342 : CompactSpace (sp32) :=
  propLogic29 _ _ _ fact25 Shared01.fact671 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact343 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact344 : ¬(PrespectralSpace (sp32)) :=
  propLogic21 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact345 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic24 _ _ _ Shared01.fact670 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic21 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact348 : ¬(Finite (sp32)) :=
  propLogic21 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact349 : Countable (sp32) :=
  propLogic29 _ _ _ fact15 Shared01.fact675 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact350 : ¬(FirstCountableTopology (sp32)) :=
  propLogic21 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact351 : ¬(SecondCountableTopology (sp32)) :=
  propLogic21 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact352 : ¬(BaireSpace (sp32)) :=
  propLogic21 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact353 : T0Space (sp32) :=
  propLogic29 _ _ _ fact43 Shared01.fact687 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact354 : TopologyByExample.TDSpace (sp20) :=
  propLogic28 _ _ _ fact1 Shared01.fact984 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact355 : T1Space (sp20) :=
  propLogic28 _ _ _ fact0 Shared01.fact987 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact976 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact357 : ¬(T2Space (sp20)) :=
  propLogic26 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact358 : TopologyByExample.DSpace (sp20) :=
  propLogic28 _ _ _ fact49 Shared01.fact973 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact359 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact989 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact982 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact361 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic26 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic26 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic26 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic26 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact365 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic26 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact366 : CompactSpace (sp20) :=
  propLogic28 _ _ _ fact25 Shared01.fact961 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact367 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic26 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact368 : ¬(PrespectralSpace (sp20)) :=
  propLogic26 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact369 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic23 _ _ _ Shared01.fact959 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic26 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic26 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact372 : ¬(Finite (sp20)) :=
  propLogic26 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact373 : Countable (sp20) :=
  propLogic28 _ _ _ fact15 Shared01.fact970 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact374 : ¬(FirstCountableTopology (sp20)) :=
  propLogic26 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact375 : ¬(SecondCountableTopology (sp20)) :=
  propLogic26 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact376 : ¬(BaireSpace (sp20)) :=
  propLogic26 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact377 : T0Space (sp20) :=
  propLogic28 _ _ _ fact43 Shared01.fact986 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact378 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic21 _ _ _ Shared03.fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact379 : ¬(T1Space (sp21)) :=
  propLogic21 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic21 _ _ _ Shared03.fact977 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact381 : ¬(T2Space (sp21)) :=
  propLogic21 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact382 : TopologyByExample.DSpace (sp51) :=
  propLogic27 _ _ _ fact49 Shared03.fact347 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact383 : TopologyByExample.DSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact523 fact382 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact384 : TopologyByExample.SoberSpace (sp51) :=
  propLogic27 _ _ _ fact21 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact385 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic3 _ _ fact384 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact386 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact525 fact385 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact387 : TopologyByExample.SoberSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact524 fact384 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact388 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic21 _ _ _ Shared03.fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h813 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h813
private theorem fact390 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h812 : Nonempty (OnePoint ℚ) := condition96
  have _h814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic32 _ _ _ _ _ fact13 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic24 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact392 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h819 : Nonempty (OnePoint ℚ) := condition96
  have _h820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact18 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact393 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic24 _ _ _ fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact394 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h825 : Nonempty (OnePoint ℚ) := condition96
  have _h826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact17 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact395 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic24 _ _ _ fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact396 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  have _h831 : Nonempty (OnePoint ℚ) := condition96
  have _h832 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact23 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact397 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic24 _ _ _ fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact398 : CompactSpace (sp51) :=
  propLogic27 _ _ _ fact25 Shared03.fact342 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact399 : CompactSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact533 fact398 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact400 : ¬(LocallyCompactSpace (sp51)) :=
  have _h841 : Nonempty (OnePoint ℚ) := condition96
  have _h842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic56 _ _ _ fact22 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact401 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic24 _ _ _ fact400 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact402 : ¬(PrespectralSpace (sp51)) :=
  have _h847 : Nonempty (OnePoint ℚ) := condition96
  have _h848 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact28 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact403 : ¬(PrespectralSpace (sp21)) :=
  propLogic24 _ _ _ fact402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact404 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h853 : Nonempty (OnePoint ℚ) := condition96
  have _h854 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic25 _ _ _ _ _ Shared03.fact341 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact405 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic24 _ _ _ fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact406 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h859 : Nonempty (OnePoint ℚ) := condition96
  have _h860 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact351 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic24 _ _ _ fact406 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic21 _ _ _ Shared03.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact409 : ¬(Finite (sp21)) :=
  propLogic21 _ _ _ Shared03.fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact410 : Countable (sp51) :=
  propLogic27 _ _ _ fact15 Shared03.fact346 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact411 : Countable (sp21) :=
  propLogic29 _ _ _ Shared03.fact118 fact410 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact412 : ¬(FirstCountableTopology (sp51)) :=
  have _h873 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic31 _ _ fact10 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact413 : ¬(FirstCountableTopology (sp21)) :=
  propLogic24 _ _ _ fact412 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact414 : ¬(SecondCountableTopology (sp51)) :=
  have _h878 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic31 _ _ fact16 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact415 : ¬(SecondCountableTopology (sp21)) :=
  propLogic24 _ _ _ fact414 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact416 : ¬(BaireSpace (sp51)) :=
  have _h883 : Nonempty (OnePoint ℚ) := condition96
  have _h884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic55 _ _ _ _ _ _ _ fact41 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact417 : ¬(BaireSpace (sp21)) :=
  propLogic24 _ _ _ fact416 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact418 : T0Space (sp51) :=
  propLogic27 _ _ _ fact43 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact419 : T0Space (sp21) :=
  propLogic29 _ _ _ Shared03.fact67 fact418 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact420 : TopologyByExample.TDSpace (sp51) :=
  propLogic27 _ _ _ fact1 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact421 : ¬(T1Space (sp51)) :=
  have _h894 : Nonempty (OnePoint ℚ) := condition96
  have _h895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact356 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact422 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h898 : Nonempty (OnePoint ℚ) := condition96
  have _h899 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic88 _ _ _ Shared03.fact350 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact423 : ¬(T2Space (sp51)) :=
  have _h902 : Nonempty (OnePoint ℚ) := condition96
  have _h903 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact357 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact424 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h906 : Nonempty (OnePoint ℚ) := condition96
  have _h907 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact11 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact425 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h910 : Nonempty (OnePoint ℚ) := condition96
  have _h911 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact360 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact426 : ¬(Finite (sp51)) :=
  have _h914 : Nonempty (OnePoint ℚ) := condition96
  have _h915 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact348 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact427 : TopologyByExample.TDSpace (sp57) :=
  propLogic67 _ _ _ fact1 Shared03.fact734 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact428 : T1Space (sp57) :=
  propLogic67 _ _ _ fact0 Shared03.fact733 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact429 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact786 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact430 : ¬(T2Space (sp57)) :=
  propLogic22 _ _ _ fact5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact431 : TopologyByExample.DSpace (sp57) :=
  propLogic67 _ _ _ fact49 Shared03.fact755 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact432 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic67 _ _ _ fact213 Shared01.fact1287 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact433 : TopologyByExample.SoberSpace (sp57) :=
  propLogic67 _ _ _ fact21 Shared03.fact763 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact434 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic22 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact435 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic22 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic22 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact437 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic22 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact438 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic22 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact439 : CompactSpace (sp57) :=
  propLogic67 _ _ _ fact25 Shared02.fact876 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact440 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic22 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact441 : ¬(PrespectralSpace (sp57)) :=
  propLogic22 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact442 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact745 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact443 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic22 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic22 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact445 : ¬(Finite (sp57)) :=
  propLogic22 _ _ _ fact36 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact446 : Countable (sp57) :=
  propLogic67 _ _ _ fact15 Shared03.fact753 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact447 : ¬(FirstCountableTopology (sp57)) :=
  propLogic22 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact448 : ¬(SecondCountableTopology (sp57)) :=
  propLogic22 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact449 : ¬(BaireSpace (sp57)) :=
  propLogic22 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact450 : T0Space (sp57) :=
  propLogic67 _ _ _ fact43 Shared03.fact766 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact451 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic30 _ _ _ Shared00.fact271 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact302 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact275 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact274 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact455 : ¬(CompactSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact281 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact456 : ¬(PrespectralSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact288 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact300 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic30 _ _ _ Shared00.fact308 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact459 : ¬(Finite (sp19)) :=
  propLogic30 _ _ _ Shared00.fact296 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact460 : Countable (sp19) :=
  propLogic67 _ _ _ Shared00.fact388 Shared00.fact277 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact461 : TopologyByExample.TDSpace (sp62) :=
  propLogic28 _ _ _ Shared03.fact790 Shared00.fact395 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp66)))
private theorem fact462 : T1Space (sp62) :=
  propLogic28 _ _ _ Shared03.fact783 Shared00.fact389 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp66)))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic23 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact464 : ¬(T2Space (sp62)) :=
  propLogic23 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp66)))
private theorem fact465 : TopologyByExample.DSpace (sp62) :=
  propLogic28 _ _ _ Shared03.fact784 Shared00.fact390 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact466 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic28 _ _ _ Shared03.fact820 Shared00.fact398 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp66)))
private theorem fact467 : TopologyByExample.SoberSpace (sp62) :=
  propLogic28 _ _ _ Shared03.fact788 Shared00.fact394 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp66)))
private theorem fact468 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic1 _ _ Shared00.fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp66)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic23 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp66)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic11 _ _ _ Shared00.fact395 fact468 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp66)))
private theorem fact471 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic23 _ _ _ fact470 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp66)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic5 _ _ _ Shared00.fact388 Shared00.fact393 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp66)))
private theorem fact473 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic1 _ _ fact472 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp66)))
private theorem fact474 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic23 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact475 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic23 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact476 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ Shared00.fact13 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact477 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ fact476 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact478 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic10 _ _ _ Shared00.fact394 fact477 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp66)))
private theorem fact479 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic23 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact480 : ¬(CompactSpace (sp62)) :=
  propLogic26 _ _ _ Shared03.fact806 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact481 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic23 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact482 : ¬(PrespectralSpace (sp66)) :=
  propLogic1 _ _ fact477 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp66)))
private theorem fact483 : ¬(PrespectralSpace (sp62)) :=
  propLogic23 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp66)))
private theorem fact484 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic28 _ _ _ Shared03.fact805 Shared00.fact385 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp66)))
private theorem fact485 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ Shared00.fact13 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact487 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic31 _ _ fact486 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact488 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic23 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp66)))
private theorem fact489 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic23 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp66)))
private theorem fact490 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic17 _ _ _ Shared00.fact12 Shared00.fact5 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact491 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact492 : ¬(Finite (sp66)) :=
  propLogic52 _ _ fact491 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact493 : ¬(Finite (sp62)) :=
  propLogic23 _ _ _ fact492 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp66)))
private theorem fact494 : Countable (sp62) :=
  propLogic28 _ _ _ Shared03.fact772 Shared00.fact388 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact495 : ¬(FirstCountableTopology (sp62)) :=
  propLogic23 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact496 : ¬(SecondCountableTopology (sp62)) :=
  propLogic23 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact497 : ¬(BaireSpace (sp62)) :=
  propLogic26 _ _ _ Shared03.fact778 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp66)))
private theorem fact498 : T0Space (sp62) :=
  propLogic28 _ _ _ Shared03.fact792 Shared00.fact396 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp66)))
private theorem fact499 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact790 fact1 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact500 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact783 fact0 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact501 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact804 fact209 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact502 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact5 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact503 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact784 fact49 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact504 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact820 fact213 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact505 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact788 fact21 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact506 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact507 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact13 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact508 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact509 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact510 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact511 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic26 _ _ _ Shared03.fact806 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact512 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact513 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact514 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact805 fact224 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact516 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact517 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact36 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact518 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact772 fact15 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact519 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact520 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact521 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic23 _ _ _ fact41 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact522 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic28 _ _ _ Shared03.fact792 fact43 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact523 : TopologyByExample.TDSpace (sp59) :=
  propLogic67 _ _ _ fact1 Shared02.fact414 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(T1Space (sp59)) :=
  propLogic30 _ _ _ Shared03.fact723 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact709 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(T2Space (sp59)) :=
  propLogic30 _ _ _ Shared03.fact725 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact126 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact716 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact717 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic22 _ _ _ fact11 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic22 _ _ _ fact13 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic22 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic22 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic22 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : CompactSpace (sp59) :=
  propLogic67 _ _ _ fact25 Shared03.fact694 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic22 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : ¬(PrespectralSpace (sp59)) :=
  propLogic22 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic67 _ _ _ fact224 Shared03.fact968 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic22 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact729 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : ¬(Finite (sp59)) :=
  propLogic30 _ _ _ Shared03.fact706 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : Countable (sp59) :=
  propLogic67 _ _ _ fact15 Shared03.fact121 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact543 : ¬(FirstCountableTopology (sp59)) :=
  propLogic22 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact544 : ¬(SecondCountableTopology (sp59)) :=
  propLogic22 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact545 : ¬(BaireSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact688 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact546 : T0Space (sp59) :=
  propLogic67 _ _ _ fact43 Shared03.fact172 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact547 : TopologyByExample.TDSpace (sp67) :=
  propLogic28 _ _ _ fact1 Shared03.fact424 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact548 : TopologyByExample.TDSpace (sp47) :=
  propLogic15 _ _ fact547 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition549 : Nonempty (sp67) := by
  have h1163 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h1163
  have h1162 : Nonempty (sp67) := inferInstance
  exact h1162
private theorem fact550 : ¬(T1Space (sp47)) :=
  have _h1164 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact551 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1167 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact552 : ¬(T2Space (sp47)) :=
  have _h1170 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact553 : TopologyByExample.DSpace (sp67) :=
  propLogic28 _ _ _ fact49 Shared03.fact392 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : TopologyByExample.DSpace (sp47) :=
  propLogic15 _ _ fact553 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact555 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic23 _ _ _ Shared03.fact393 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic13 _ _ fact555 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic23 _ _ _ Shared03.fact394 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact558 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic13 _ _ fact557 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic23 _ _ _ Shared03.fact389 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic13 _ _ fact559 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact561 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic23 _ _ _ Shared03.fact425 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic13 _ _ fact561 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact563 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic23 _ _ _ Shared03.fact396 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic13 _ _ fact563 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact565 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic23 _ _ _ Shared03.fact395 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic13 _ _ fact565 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact567 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic26 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact568 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic13 _ _ fact567 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact569 : CompactSpace (sp47) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact570 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic26 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact571 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic13 _ _ fact570 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact572 : ¬(PrespectralSpace (sp67)) :=
  propLogic26 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact573 : ¬(PrespectralSpace (sp47)) :=
  propLogic13 _ _ fact572 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact574 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic28 _ _ _ fact224 Shared03.fact406 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact575 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic15 _ _ fact574 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic26 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic13 _ _ fact576 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact578 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1223 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact579 : ¬(Finite (sp67)) :=
  propLogic23 _ _ _ Shared03.fact417 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact580 : ¬(Finite (sp47)) :=
  propLogic13 _ _ fact579 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact581 : Countable (sp67) :=
  propLogic28 _ _ _ fact15 Shared03.fact398 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact582 : Countable (sp47) :=
  propLogic15 _ _ fact581 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact583 : ¬(FirstCountableTopology (sp67)) :=
  propLogic26 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact584 : ¬(FirstCountableTopology (sp47)) :=
  propLogic13 _ _ fact583 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact585 : ¬(SecondCountableTopology (sp67)) :=
  propLogic26 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact586 : ¬(SecondCountableTopology (sp47)) :=
  propLogic13 _ _ fact585 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact587 : ¬(BaireSpace (sp67)) :=
  propLogic23 _ _ _ Shared03.fact402 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact588 : ¬(BaireSpace (sp47)) :=
  propLogic13 _ _ fact587 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact589 : T0Space (sp67) :=
  propLogic28 _ _ _ fact43 Shared03.fact430 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact590 : T0Space (sp47) :=
  propLogic15 _ _ fact589 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact591 : T1Space (sp67) :=
  propLogic28 _ _ _ fact0 Shared03.fact391 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic23 _ _ _ Shared02.fact676 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact593 : ¬(T2Space (sp67)) :=
  propLogic23 _ _ _ Shared02.fact687 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact594 : CompactSpace (sp67) :=
  propLogic28 _ _ _ fact25 Shared03.fact609 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact595 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic23 _ _ _ Shared02.fact691 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact596 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic26 _ _ _ Shared03.fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact597 : ¬(T1Space (sp58)) :=
  propLogic26 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic26 _ _ _ Shared03.fact977 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact599 : ¬(T2Space (sp58)) :=
  propLogic26 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact600 : TopologyByExample.DSpace (sp58) :=
  propLogic28 _ _ _ Shared03.fact523 fact49 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact601 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic28 _ _ _ Shared03.fact525 fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact602 : TopologyByExample.SoberSpace (sp58) :=
  propLogic28 _ _ _ Shared03.fact524 fact21 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact603 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic26 _ _ _ Shared03.fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact604 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic23 _ _ _ fact13 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic23 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic23 _ _ _ fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact607 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic23 _ _ _ fact23 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact608 : CompactSpace (sp58) :=
  propLogic28 _ _ _ Shared03.fact533 fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact609 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic23 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact610 : ¬(PrespectralSpace (sp58)) :=
  propLogic23 _ _ _ fact28 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact611 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic28 _ _ _ Shared03.fact86 fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic23 _ _ _ fact31 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic26 _ _ _ Shared03.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact614 : ¬(Finite (sp58)) :=
  propLogic26 _ _ _ Shared03.fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact615 : Countable (sp58) :=
  propLogic28 _ _ _ Shared03.fact118 fact15 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact616 : ¬(FirstCountableTopology (sp58)) :=
  propLogic23 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact617 : ¬(SecondCountableTopology (sp58)) :=
  propLogic23 _ _ _ fact16 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact618 : ¬(BaireSpace (sp58)) :=
  propLogic23 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact619 : T0Space (sp58) :=
  propLogic28 _ _ _ Shared03.fact67 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact620 : TopologyByExample.TDSpace (sp63) :=
  propLogic15 _ _ fact1 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact621 : ¬(T1Space (sp63)) :=
  have _h1310 : Nonempty (OnePoint ℚ) := condition96
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1313 : Nonempty (OnePoint ℚ) := condition96
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact623 : ¬(T2Space (sp63)) :=
  have _h1316 : Nonempty (OnePoint ℚ) := condition96
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact624 : TopologyByExample.DSpace (sp63) :=
  propLogic15 _ _ fact49 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact625 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic15 _ _ fact213 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact626 : TopologyByExample.SoberSpace (sp63) :=
  propLogic15 _ _ fact21 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact627 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ fact11 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact628 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ fact13 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact629 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ fact18 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact630 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ fact17 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact631 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic13 _ _ fact23 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact632 : CompactSpace (sp63) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact633 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic13 _ _ fact22 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact634 : ¬(PrespectralSpace (sp63)) :=
  propLogic13 _ _ fact28 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact635 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic15 _ _ fact224 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic13 _ _ fact31 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1345 : Nonempty (OnePoint ℚ) := condition96
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact638 : ¬(Finite (sp63)) :=
  propLogic13 _ _ fact36 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact639 : Countable (sp63) :=
  propLogic15 _ _ fact15 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact640 : ¬(FirstCountableTopology (sp63)) :=
  propLogic13 _ _ fact10 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact641 : ¬(SecondCountableTopology (sp63)) :=
  propLogic13 _ _ fact16 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact642 : ¬(BaireSpace (sp63)) :=
  propLogic13 _ _ fact41 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact643 : T0Space (sp63) :=
  propLogic15 _ _ fact43 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact644 : TopologyByExample.TDSpace (sp55) :=
  propLogic28 _ _ _ fact1 Shared00.fact395 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact645 : T1Space (sp55) :=
  propLogic28 _ _ _ fact0 Shared00.fact389 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic23 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact647 : ¬(T2Space (sp55)) :=
  propLogic23 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact648 : TopologyByExample.DSpace (sp55) :=
  propLogic28 _ _ _ fact49 Shared00.fact390 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact649 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic28 _ _ _ fact213 Shared00.fact398 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact650 : TopologyByExample.SoberSpace (sp55) :=
  propLogic28 _ _ _ fact21 Shared00.fact394 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact651 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic23 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact652 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic23 _ _ _ fact470 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact653 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic23 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact654 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic23 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact655 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic23 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact656 : CompactSpace (sp55) :=
  propLogic28 _ _ _ fact25 Shared00.fact386 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact657 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic23 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact658 : ¬(PrespectralSpace (sp55)) :=
  propLogic23 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact659 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic28 _ _ _ fact224 Shared00.fact385 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic23 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic23 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact662 : ¬(Finite (sp55)) :=
  propLogic23 _ _ _ fact492 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact663 : Countable (sp55) :=
  propLogic28 _ _ _ fact15 Shared00.fact388 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact664 : ¬(FirstCountableTopology (sp55)) :=
  propLogic23 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact665 : ¬(SecondCountableTopology (sp55)) :=
  propLogic23 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact666 : ¬(BaireSpace (sp55)) :=
  propLogic26 _ _ _ fact41 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact667 : T0Space (sp55) :=
  propLogic28 _ _ _ fact43 Shared00.fact396 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact668 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact578 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact669 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic23 _ _ _ fact668 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact670 : ¬(T1Space (sp7)) :=
  propLogic26 _ _ _ Shared03.fact723 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact709 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact672 : ¬(T2Space (sp7)) :=
  propLogic26 _ _ _ Shared03.fact725 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact673 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact126 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact716 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact717 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic26 _ _ _ Shared03.fact579 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic23 _ _ _ fact676 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact678 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic28 _ _ _ Shared03.fact861 Shared03.fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact679 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic28 _ _ _ Shared03.fact981 fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact583 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic23 _ _ _ fact680 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact582 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic23 _ _ _ fact682 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact684 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic28 _ _ _ Shared03.fact597 Shared03.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact685 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic28 _ _ _ Shared03.fact113 fact684 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact686 : CompactSpace (sp25) :=
  propLogic28 _ _ _ Shared03.fact594 Shared03.fact367 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact687 : CompactSpace (sp7) :=
  propLogic28 _ _ _ Shared03.fact694 fact686 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact688 : LocallyCompactSpace (sp25) :=
  propLogic28 _ _ _ Shared03.fact587 Shared03.fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact689 : LocallyCompactSpace (sp7) :=
  propLogic28 _ _ _ Shared03.fact112 fact688 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact690 : PrespectralSpace (sp25) :=
  propLogic28 _ _ _ Shared03.fact586 Shared03.fact368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact691 : PrespectralSpace (sp7) :=
  propLogic28 _ _ _ Shared03.fact697 fact690 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact692 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic28 _ _ _ Shared02.fact1078 Shared03.fact366 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact693 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic28 _ _ _ Shared03.fact968 fact692 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact694 : TopologicalSpace.NoetherianSpace (sp25) :=
  propLogic28 _ _ _ Shared03.fact585 Shared03.fact365 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact695 : TopologicalSpace.NoetherianSpace (sp7) :=
  propLogic28 _ _ _ Shared03.fact89 fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact729 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact697 : ¬(Finite (sp7)) :=
  propLogic26 _ _ _ Shared03.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact698 : ¬(Countable (sp25)) :=
  propLogic23 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact699 : ¬(Countable (sp7)) :=
  propLogic23 _ _ _ fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact700 : FirstCountableTopology (sp25) :=
  propLogic28 _ _ _ Shared03.fact601 Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact701 : FirstCountableTopology (sp7) :=
  propLogic28 _ _ _ Shared03.fact975 fact700 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact702 : ¬(SecondCountableTopology (sp25)) :=
  propLogic23 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact703 : ¬(SecondCountableTopology (sp7)) :=
  propLogic23 _ _ _ fact702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact704 : ¬(BaireSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact688 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact705 : T0Space (sp25) :=
  propLogic28 _ _ _ Shared03.fact577 Shared03.fact377 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact706 : T0Space (sp7) :=
  propLogic28 _ _ _ Shared03.fact172 fact705 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact707 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic26 _ _ _ Shared03.fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact708 : ¬(T1Space (sp11)) :=
  propLogic26 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact709 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic26 _ _ _ Shared03.fact977 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact710 : ¬(T2Space (sp11)) :=
  propLogic26 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact711 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic22 _ _ _ Shared03.fact126 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact712 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic23 _ _ _ fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact713 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic22 _ _ _ Shared03.fact716 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic23 _ _ _ fact713 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic22 _ _ _ Shared03.fact717 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact716 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic23 _ _ _ fact715 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact717 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic26 _ _ _ Shared03.fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact718 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact981 Shared03.fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact719 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact980 fact718 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact720 : TopologyByExample.BSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact963 Shared03.fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact721 : TopologyByExample.BSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact101 fact720 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact722 : TopologyByExample.CSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact966 Shared03.fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact723 : TopologyByExample.CSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact102 fact722 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact724 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact113 Shared03.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact725 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact104 fact724 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact726 : CompactSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact694 Shared03.fact367 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact727 : CompactSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact533 fact726 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact728 : LocallyCompactSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact112 Shared03.fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact729 : LocallyCompactSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact103 fact728 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact730 : PrespectralSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact697 Shared03.fact368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact731 : PrespectralSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact536 fact730 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact732 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact968 Shared03.fact366 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact733 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact86 fact732 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact734 : TopologicalSpace.NoetherianSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact89 Shared03.fact365 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact735 : TopologicalSpace.NoetherianSpace (sp11) :=
  propLogic28 _ _ _ Shared03.fact85 fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact736 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic26 _ _ _ Shared03.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact737 : ¬(Finite (sp11)) :=
  propLogic26 _ _ _ Shared03.fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact738 : ¬(Countable (sp37)) :=
  propLogic30 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact739 : ¬(Countable (sp11)) :=
  propLogic23 _ _ _ fact738 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact740 : FirstCountableTopology (sp37) :=
  propLogic67 _ _ _ Shared03.fact975 Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact741 : FirstCountableTopology (sp11) :=
  propLogic28 _ _ _ Shared03.fact551 fact740 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact742 : ¬(SecondCountableTopology (sp37)) :=
  propLogic30 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact743 : ¬(SecondCountableTopology (sp11)) :=
  propLogic23 _ _ _ fact742 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact744 : ¬(BaireSpace (sp37)) :=
  propLogic22 _ _ _ Shared03.fact688 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact745 : ¬(BaireSpace (sp11)) :=
  propLogic23 _ _ _ fact744 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact746 : T0Space (sp37) :=
  propLogic67 _ _ _ Shared03.fact172 Shared03.fact377 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact747 : T0Space (sp11) :=
  propLogic28 _ _ _ Shared03.fact67 fact746 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact748 : TopologyByExample.TDSpace (sp37) :=
  propLogic67 _ _ _ Shared02.fact414 Shared03.fact381 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact749 : ¬(T1Space (sp37)) :=
  propLogic22 _ _ _ Shared03.fact723 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic22 _ _ _ Shared03.fact709 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact751 : ¬(T2Space (sp37)) :=
  propLogic22 _ _ _ Shared03.fact725 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact752 : AlexandrovDiscrete (sp37) :=
  propLogic67 _ _ _ Shared03.fact111 Shared03.fact361 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact753 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic22 _ _ _ Shared03.fact729 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact754 : ¬(Finite (sp37)) :=
  propLogic22 _ _ _ Shared03.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact755 : TopologyByExample.TDSpace (sp5) :=
  propLogic28 _ _ _ Shared00.fact395 Shared02.fact556 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : ¬(T1Space (sp5)) :=
  propLogic23 _ _ _ Shared02.fact560 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic26 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(T2Space (sp5)) :=
  propLogic26 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact533 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact563 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact553 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic26 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic26 _ _ _ fact470 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic26 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic26 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : CompactSpace (sp5) :=
  propLogic28 _ _ _ Shared00.fact386 Shared02.fact521 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic26 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(PrespectralSpace (sp5)) :=
  propLogic26 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact518 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic26 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic26 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : ¬(Finite (sp5)) :=
  propLogic26 _ _ _ fact492 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : ¬(Countable (sp5)) :=
  propLogic23 _ _ _ Shared02.fact531 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(FirstCountableTopology (sp5)) :=
  propLogic26 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact776 : ¬(SecondCountableTopology (sp5)) :=
  propLogic26 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : BaireSpace (sp5) :=
  propLogic28 _ _ _ Shared00.fact384 Shared02.fact515 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : T0Space (sp5) :=
  propLogic28 _ _ _ Shared00.fact396 Shared02.fact558 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : TopologyByExample.TDSpace (sp29) :=
  propLogic27 _ _ _ Shared00.fact395 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact780 : TopologyByExample.TDSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact649 fact779 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition781 : Nonempty (sp66) := by
  have h1635 : Nonempty (sp66) := inferInstance
  exact h1635
private theorem fact782 : ¬(T1Space (sp29)) :=
  have _h1636 : Nonempty (sp66) := condition781
  have _h1637 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact356 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact783 : ¬(T1Space (sp16)) :=
  propLogic23 _ _ _ fact782 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact784 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic26 _ _ _ Shared01.fact736 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact785 : ¬(T2Space (sp16)) :=
  propLogic26 _ _ _ Shared01.fact750 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact786 : TopologyByExample.DSpace (sp29) :=
  propLogic27 _ _ _ Shared00.fact390 Shared03.fact347 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact787 : TopologyByExample.DSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact635 fact786 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic26 _ _ _ Shared03.fact646 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic26 _ _ _ Shared03.fact647 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic26 _ _ _ Shared01.fact694 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic26 _ _ _ Shared01.fact740 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic26 _ _ _ Shared01.fact703 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic26 _ _ _ Shared01.fact702 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact794 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  have _h1662 : Nonempty (sp66) := condition781
  have _h1663 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact478 («conditional_rule.product-core-compact» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic23 _ _ _ fact794 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact796 : CompactSpace (sp29) :=
  propLogic27 _ _ _ Shared00.fact386 Shared03.fact342 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact797 : CompactSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact625 fact796 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact798 : ¬(LocallyCompactSpace (sp29)) :=
  have _h1672 : Nonempty (sp66) := condition781
  have _h1673 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic56 _ _ _ fact477 («conditional_rule.product-locally-compact-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact799 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic23 _ _ _ fact798 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact800 : ¬(PrespectralSpace (sp29)) :=
  have _h1678 : Nonempty (sp66) := condition781
  have _h1679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact482 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact801 : ¬(PrespectralSpace (sp16)) :=
  propLogic23 _ _ _ fact800 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact802 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  have _h1684 : Nonempty (sp66) := condition781
  have _h1685 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic25 _ _ _ _ _ Shared03.fact341 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact803 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic23 _ _ _ fact802 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact804 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  have _h1690 : Nonempty (sp66) := condition781
  have _h1691 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact351 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic23 _ _ _ fact804 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic26 _ _ _ Shared01.fact754 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact807 : ¬(Finite (sp16)) :=
  propLogic26 _ _ _ Shared01.fact733 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact808 : ¬(Countable (sp16)) :=
  propLogic26 _ _ _ Shared01.fact727 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact809 : ¬(FirstCountableTopology (sp16)) :=
  propLogic26 _ _ _ Shared03.fact638 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact810 : ¬(SecondCountableTopology (sp16)) :=
  propLogic26 _ _ _ Shared03.fact644 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact811 : BaireSpace (sp29) :=
  have _h1706 : Nonempty (sp66) := condition781
  have _h1707 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic61 _ _ _ _ _ _ _ Shared00.fact384 Shared03.fact344 Shared03.fact359 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact812 : BaireSpace (sp16) :=
  propLogic28 _ _ _ Shared03.fact621 fact811 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact813 : T0Space (sp29) :=
  propLogic27 _ _ _ Shared00.fact396 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact814 : T0Space (sp16) :=
  propLogic28 _ _ _ Shared03.fact651 fact813 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp29)))
private theorem fact815 : TopologyByExample.TDSpace (sp35) :=
  propLogic27 _ _ _ Shared00.fact395 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact816 : TopologyByExample.TDSpace (sp18) :=
  propLogic28 _ _ _ Shared03.fact649 fact815 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact817 : T1Space (sp35) :=
  propLogic27 _ _ _ Shared00.fact389 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact818 : T1Space (sp18) :=
  propLogic28 _ _ _ Shared03.fact634 fact817 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic26 _ _ _ Shared01.fact736 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact820 : ¬(T2Space (sp18)) :=
  propLogic26 _ _ _ Shared01.fact750 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact821 : TopologyByExample.DSpace (sp35) :=
  propLogic27 _ _ _ Shared00.fact390 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact822 : TopologyByExample.DSpace (sp18) :=
  propLogic28 _ _ _ Shared03.fact635 fact821 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact823 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact646 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact824 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact647 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact825 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic26 _ _ _ Shared01.fact694 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact826 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic26 _ _ _ Shared01.fact740 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact827 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic26 _ _ _ Shared01.fact703 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact828 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic26 _ _ _ Shared01.fact702 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact829 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  have _h1744 : Nonempty (sp66) := condition781
  have _h1745 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic22 _ _ _ fact478 («conditional_rule.product-core-compact» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact830 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic23 _ _ _ fact829 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact831 : CompactSpace (sp35) :=
  propLogic27 _ _ _ Shared00.fact386 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact832 : CompactSpace (sp18) :=
  propLogic28 _ _ _ Shared03.fact625 fact831 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact833 : ¬(LocallyCompactSpace (sp35)) :=
  have _h1754 : Nonempty (sp66) := condition781
  have _h1755 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic56 _ _ _ fact477 («conditional_rule.product-locally-compact-factors» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact834 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic23 _ _ _ fact833 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact835 : ¬(PrespectralSpace (sp35)) :=
  have _h1760 : Nonempty (sp66) := condition781
  have _h1761 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic22 _ _ _ fact482 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact836 : ¬(PrespectralSpace (sp18)) :=
  propLogic23 _ _ _ fact835 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact837 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h1766 : Nonempty (sp66) := condition781
  have _h1767 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic25 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact838 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic23 _ _ _ fact837 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h1772 : Nonempty (sp66) := condition781
  have _h1773 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact840 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic23 _ _ _ fact839 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact841 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic26 _ _ _ Shared01.fact754 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact842 : ¬(Finite (sp18)) :=
  propLogic26 _ _ _ Shared01.fact733 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact843 : ¬(Countable (sp18)) :=
  propLogic26 _ _ _ Shared01.fact727 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact844 : ¬(FirstCountableTopology (sp18)) :=
  propLogic26 _ _ _ Shared03.fact638 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact845 : ¬(SecondCountableTopology (sp18)) :=
  propLogic26 _ _ _ Shared03.fact644 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact846 : BaireSpace (sp35) :=
  have _h1788 : Nonempty (sp66) := condition781
  have _h1789 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic61 _ _ _ _ _ _ _ Shared00.fact384 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact847 : BaireSpace (sp18) :=
  propLogic28 _ _ _ Shared03.fact621 fact846 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact848 : T0Space (sp35) :=
  propLogic27 _ _ _ Shared00.fact396 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact849 : T0Space (sp18) :=
  propLogic28 _ _ _ Shared03.fact651 fact848 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact850 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic21 _ _ _ Shared03.fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact851 : ¬(T1Space (sp14)) :=
  propLogic21 _ _ _ Shared02.fact685 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact852 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1802 : Nonempty (sp66) := condition781
  have _h1803 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic88 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact853 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic24 _ _ _ fact852 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact854 : ¬(T2Space (sp35)) :=
  have _h1808 : Nonempty (sp66) := condition781
  have _h1809 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact855 : ¬(T2Space (sp14)) :=
  propLogic24 _ _ _ fact854 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact856 : TopologyByExample.DSpace (sp14) :=
  propLogic29 _ _ _ Shared02.fact669 fact821 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact857 : TopologyByExample.SoberSpace (sp35) :=
  propLogic27 _ _ _ Shared00.fact394 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact858 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp35)))
private theorem fact859 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic29 _ _ _ Shared02.fact576 fact858 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact860 : TopologyByExample.SoberSpace (sp14) :=
  propLogic29 _ _ _ Shared02.fact575 fact857 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h1824 : Nonempty (sp66) := condition781
  have _h1825 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic24 _ _ _ fact861 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact863 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h1830 : Nonempty (sp66) := condition781
  have _h1831 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic74 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact864 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic24 _ _ _ fact863 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact865 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h1836 : Nonempty (sp66) := condition781
  have _h1837 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact866 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic24 _ _ _ fact865 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact867 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h1842 : Nonempty (sp66) := condition781
  have _h1843 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact868 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic24 _ _ _ fact867 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact869 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic24 _ _ _ fact829 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact870 : CompactSpace (sp14) :=
  propLogic29 _ _ _ Shared03.fact695 fact831 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact871 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic24 _ _ _ fact833 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact872 : ¬(PrespectralSpace (sp14)) :=
  propLogic24 _ _ _ fact835 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact873 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic24 _ _ _ fact837 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact874 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic24 _ _ _ fact839 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact875 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1860 : Nonempty (sp66) := condition781
  have _h1861 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact876 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic24 _ _ _ fact875 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact877 : ¬(Finite (sp35)) :=
  have _h1866 : Nonempty (sp66) := condition781
  have _h1867 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact878 : ¬(Finite (sp14)) :=
  propLogic24 _ _ _ fact877 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact879 : ¬(Countable (sp35)) :=
  have _h1872 : Nonempty (sp66) := condition781
  have _h1873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic30 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact880 : ¬(Countable (sp14)) :=
  propLogic24 _ _ _ fact879 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact881 : ¬(FirstCountableTopology (sp35)) :=
  have _h1878 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ Shared00.fact391 («conditional_rule.product-first-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact882 : ¬(FirstCountableTopology (sp14)) :=
  propLogic24 _ _ _ fact881 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact883 : ¬(SecondCountableTopology (sp35)) :=
  have _h1883 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition97
  propLogic31 _ _ Shared00.fact393 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact884 : ¬(SecondCountableTopology (sp14)) :=
  propLogic24 _ _ _ fact883 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact885 : BaireSpace (sp14) :=
  propLogic29 _ _ _ Shared00.fact738 fact846 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact886 : T0Space (sp14) :=
  propLogic29 _ _ _ Shared03.fact721 fact848 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp35)))
private theorem fact887 : TopologyByExample.TDSpace (sp61) :=
  propLogic28 _ _ _ Shared02.fact491 Shared00.fact395 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact888 : T1Space (sp61) :=
  propLogic28 _ _ _ Shared02.fact494 Shared00.fact389 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact889 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic23 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact890 : ¬(T2Space (sp61)) :=
  propLogic23 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact891 : TopologyByExample.DSpace (sp61) :=
  propLogic28 _ _ _ Shared02.fact477 Shared00.fact390 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact892 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic28 _ _ _ Shared02.fact495 Shared00.fact398 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact893 : TopologyByExample.SoberSpace (sp61) :=
  propLogic28 _ _ _ Shared02.fact490 Shared00.fact394 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact894 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic23 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact895 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic23 _ _ _ fact470 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact896 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic23 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact897 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic23 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact898 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic23 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact899 : ¬(CompactSpace (sp61)) :=
  propLogic26 _ _ _ Shared02.fact469 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact900 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic23 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact901 : ¬(PrespectralSpace (sp61)) :=
  propLogic23 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact902 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic28 _ _ _ Shared02.fact468 Shared00.fact385 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact903 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic23 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact904 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic23 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact905 : ¬(Finite (sp61)) :=
  propLogic23 _ _ _ fact492 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact906 : ¬(Countable (sp61)) :=
  propLogic26 _ _ _ Shared02.fact475 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact907 : ¬(FirstCountableTopology (sp61)) :=
  propLogic23 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact908 : ¬(SecondCountableTopology (sp61)) :=
  propLogic23 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact909 : BaireSpace (sp61) :=
  propLogic28 _ _ _ Shared02.fact462 Shared00.fact384 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact910 : T0Space (sp61) :=
  propLogic28 _ _ _ Shared02.fact493 Shared00.fact396 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact911 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact912 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact911 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact913 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact912 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact914 : R0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact913 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact915 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact916 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact915 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact917 : T0Space TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact916 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact918 : T1Space TopologyByExample.SequentialFan :=
  propLogic41 _ _ _ fact914 fact917 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact919 : T1Space (sp65) :=
  propLogic48 _ _ fact918 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact920 : TopologyByExample.TDSpace (sp65) :=
  propLogic0 _ _ fact919 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact921 : TopologyByExample.TDSpace (sp56) :=
  propLogic28 _ _ _ Shared02.fact491 fact920 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact922 : T1Space (sp56) :=
  propLogic28 _ _ _ Shared02.fact494 fact919 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact923 : TopologyByExample.KCSpace (sp65) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact924 : TopologyByExample.KCSpace (sp56) :=
  propLogic28 _ _ _ Shared02.fact467 fact923 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact925 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact926 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact925 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact927 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ _ fact913 fact926 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact928 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact929 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic20 _ _ _ fact927 fact928 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact930 : ¬(T2Space (sp65)) :=
  propLogic50 _ _ _ fact929 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact931 : ¬(T2Space (sp56)) :=
  propLogic23 _ _ _ fact930 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact932 : TopologyByExample.DSpace (sp65) :=
  propLogic0 _ _ fact919 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact933 : TopologyByExample.DSpace (sp56) :=
  propLogic28 _ _ _ Shared02.fact477 fact932 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact934 : T25Space TopologyByExample.SequentialFan :=
  propLogic42 _ _ _ fact917 fact913 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact935 : T2Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact934 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact936 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic51 _ _ _ _ _ _ _ _ _ _ fact935 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact937 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic28 _ _ _ Shared02.fact495 fact936 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact938 : TopologyByExample.SoberSpace (sp65) :=
  propLogic49 _ _ _ _ _ _ _ _ _ _ fact935 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact939 : TopologyByExample.SoberSpace (sp56) :=
  propLogic28 _ _ _ Shared02.fact490 fact938 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact940 : ¬(FirstCountableTopology (sp65)) :=
  propLogic31 _ _ fact928 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact941 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic1 _ _ fact940 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp65)))
private theorem fact942 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic23 _ _ _ fact941 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact943 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic11 _ _ _ fact920 fact941 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact944 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic23 _ _ _ fact943 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact945 : Countable (sp65) :=
  propLogic48 _ _ fact925 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact946 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact928 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact947 : ¬(SecondCountableTopology (sp65)) :=
  propLogic31 _ _ fact946 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic5 _ _ _ fact945 fact947 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp65)))
private theorem fact949 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic1 _ _ fact948 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic23 _ _ _ fact949 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic23 _ _ _ fact948 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact952 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact929 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact953 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ fact952 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact954 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic10 _ _ _ fact938 fact953 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp65)))
private theorem fact955 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic23 _ _ _ fact954 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact956 : ¬(CompactSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact469 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact957 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic23 _ _ _ fact953 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact958 : ¬(PrespectralSpace (sp65)) :=
  propLogic1 _ _ fact953 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact959 : ¬(PrespectralSpace (sp56)) :=
  propLogic23 _ _ _ fact958 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact960 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ fact935 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact961 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic28 _ _ _ Shared02.fact468 fact960 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact962 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact916 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact963 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact946 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact964 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic122 _ _ _ _ _ fact925 fact918 fact962 fact963 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact965 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic31 _ _ fact964 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact966 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic23 _ _ _ fact965 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact967 : ¬(CompletelyRegularSpace (sp65)) :=
  propLogic47 _ _ _ _ fact918 fact929 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact968 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic2 _ _ fact967 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp65)))
private theorem fact969 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic23 _ _ _ fact968 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact970 : ¬(Finite (sp65)) :=
  propLogic52 _ _ fact963 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact971 : ¬(Finite (sp56)) :=
  propLogic23 _ _ _ fact970 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact972 : ¬(Countable (sp56)) :=
  propLogic26 _ _ _ Shared02.fact475 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact973 : ¬(FirstCountableTopology (sp56)) :=
  propLogic23 _ _ _ fact940 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact974 : ¬(SecondCountableTopology (sp56)) :=
  propLogic23 _ _ _ fact947 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact975 : BaireSpace (sp65) :=
  propLogic45 _ _ fact962 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact976 : BaireSpace (sp56) :=
  propLogic28 _ _ _ Shared02.fact462 fact975 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact977 : T0Space (sp65) :=
  propLogic48 _ _ fact917 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact978 : T0Space (sp56) :=
  propLogic28 _ _ _ Shared02.fact493 fact977 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact979 : TopologyByExample.TDSpace (sp23) :=
  propLogic67 _ _ _ Shared00.fact395 Shared02.fact554 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact980 : ¬(T1Space (sp23)) :=
  propLogic30 _ _ _ Shared03.fact565 («conditional_rule.sum-t1» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact981 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic30 _ _ _ Shared03.fact555 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact982 : ¬(T2Space (sp23)) :=
  propLogic30 _ _ _ Shared03.fact567 («conditional_rule.sum-t2» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact983 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic30 _ _ _ Shared03.fact544 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact984 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic30 _ _ _ Shared03.fact554 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact985 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic30 _ _ _ Shared03.fact561 («conditional_rule.sum-sober» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact986 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic22 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic30 _ _ _ Shared03.fact546 («conditional_rule.sum-scott» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic22 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact989 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic22 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact990 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic22 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact991 : CompactSpace (sp23) :=
  propLogic67 _ _ _ Shared00.fact386 Shared03.fact532 («conditional_rule.sum-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact992 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic22 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact993 : ¬(PrespectralSpace (sp23)) :=
  propLogic22 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact994 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic67 _ _ _ Shared00.fact385 Shared00.fact216 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact995 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic22 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact996 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic30 _ _ _ Shared03.fact575 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact997 : ¬(Finite (sp23)) :=
  propLogic30 _ _ _ Shared03.fact547 («conditional_rule.sum-finite» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact998 : ¬(Countable (sp23)) :=
  propLogic30 _ _ _ Shared03.fact542 («conditional_rule.sum-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact999 : ¬(FirstCountableTopology (sp23)) :=
  propLogic22 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1000 : ¬(SecondCountableTopology (sp23)) :=
  propLogic30 _ _ _ Shared03.fact559 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1001 : BaireSpace (sp23) :=
  propLogic67 _ _ _ Shared00.fact384 Shared03.fact522 («conditional_rule.sum-baire» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1002 : T0Space (sp23) :=
  propLogic67 _ _ _ Shared00.fact396 Shared03.fact553 («conditional_rule.sum-t0» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1003 : TopologyByExample.TDSpace (sp50) :=
  propLogic67 _ _ _ Shared03.fact649 Shared00.fact395 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1004 : T1Space (sp50) :=
  propLogic67 _ _ _ Shared03.fact634 Shared00.fact389 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1005 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic22 _ _ _ Shared01.fact736 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1006 : ¬(T2Space (sp50)) :=
  propLogic22 _ _ _ Shared01.fact750 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1007 : TopologyByExample.DSpace (sp50) :=
  propLogic67 _ _ _ Shared03.fact635 Shared00.fact390 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1008 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact646 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1009 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact647 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1010 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic22 _ _ _ Shared01.fact694 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1011 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic22 _ _ _ Shared01.fact740 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1012 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic22 _ _ _ Shared01.fact703 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1013 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic22 _ _ _ Shared01.fact702 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1014 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic30 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1015 : CompactSpace (sp50) :=
  propLogic67 _ _ _ Shared03.fact625 Shared00.fact386 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1016 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic30 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1017 : ¬(PrespectralSpace (sp50)) :=
  propLogic30 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1018 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic67 _ _ _ Shared00.fact251 Shared00.fact385 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1019 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic30 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1020 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic22 _ _ _ Shared01.fact754 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1021 : ¬(Finite (sp50)) :=
  propLogic22 _ _ _ Shared01.fact733 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1022 : ¬(Countable (sp50)) :=
  propLogic22 _ _ _ Shared01.fact727 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1023 : ¬(FirstCountableTopology (sp50)) :=
  propLogic22 _ _ _ Shared03.fact638 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1024 : ¬(SecondCountableTopology (sp50)) :=
  propLogic22 _ _ _ Shared03.fact644 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1025 : BaireSpace (sp50) :=
  propLogic67 _ _ _ Shared03.fact621 Shared00.fact384 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1026 : T0Space (sp50) :=
  propLogic67 _ _ _ Shared03.fact651 Shared00.fact396 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact1027 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic26 _ _ _ Shared03.fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1028 : ¬(T1Space (sp45)) :=
  propLogic26 _ _ _ Shared02.fact685 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1029 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic23 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1030 : ¬(T2Space (sp45)) :=
  propLogic23 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1031 : TopologyByExample.DSpace (sp45) :=
  propLogic28 _ _ _ Shared02.fact669 Shared00.fact390 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1032 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic28 _ _ _ Shared02.fact576 Shared00.fact398 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1033 : TopologyByExample.SoberSpace (sp45) :=
  propLogic28 _ _ _ Shared02.fact575 Shared00.fact394 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1034 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic23 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1035 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic23 _ _ _ fact470 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1036 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic23 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1037 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic23 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1038 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic23 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1039 : CompactSpace (sp45) :=
  propLogic28 _ _ _ Shared03.fact695 Shared00.fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1040 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic23 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1041 : ¬(PrespectralSpace (sp45)) :=
  propLogic23 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1042 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic28 _ _ _ Shared00.fact739 Shared00.fact385 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1043 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic23 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1044 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic23 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1045 : ¬(Finite (sp45)) :=
  propLogic23 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1046 : ¬(Countable (sp45)) :=
  propLogic26 _ _ _ Shared03.fact703 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1047 : ¬(FirstCountableTopology (sp45)) :=
  propLogic23 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1048 : ¬(SecondCountableTopology (sp45)) :=
  propLogic23 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1049 : BaireSpace (sp45) :=
  propLogic28 _ _ _ Shared00.fact738 Shared00.fact384 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1050 : T0Space (sp45) :=
  propLogic28 _ _ _ Shared03.fact721 Shared00.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact1051 : TopologyByExample.TDSpace (sp52) :=
  propLogic67 _ _ _ Shared02.fact1124 Shared00.fact395 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1052 : T1Space (sp52) :=
  propLogic67 _ _ _ Shared02.fact1126 Shared00.fact389 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1053 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1054 : ¬(T2Space (sp52)) :=
  propLogic30 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1055 : TopologyByExample.DSpace (sp52) :=
  propLogic67 _ _ _ Shared02.fact1122 Shared00.fact390 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1056 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic67 _ _ _ Shared02.fact1127 Shared00.fact398 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1057 : TopologyByExample.SoberSpace (sp52) :=
  propLogic67 _ _ _ Shared02.fact1123 Shared00.fact394 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1058 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic30 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1059 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic30 _ _ _ fact470 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1060 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic30 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1061 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic30 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1062 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic30 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1063 : CompactSpace (sp52) :=
  propLogic67 _ _ _ Shared02.fact1120 Shared00.fact386 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1064 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic30 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1065 : ¬(PrespectralSpace (sp52)) :=
  propLogic30 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1066 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic67 _ _ _ Shared02.fact1119 Shared00.fact385 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1067 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic30 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1069 : ¬(Finite (sp52)) :=
  propLogic30 _ _ _ fact492 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1070 : ¬(Countable (sp52)) :=
  propLogic22 _ _ _ Shared02.fact1121 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1071 : ¬(FirstCountableTopology (sp52)) :=
  propLogic30 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1072 : ¬(SecondCountableTopology (sp52)) :=
  propLogic30 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1073 : BaireSpace (sp52) :=
  propLogic67 _ _ _ Shared02.fact1116 Shared00.fact384 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1074 : T0Space (sp52) :=
  propLogic67 _ _ _ Shared02.fact1125 Shared00.fact396 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact1075 : TopologyByExample.TDSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1124 fact920 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1076 : T1Space (sp49) :=
  propLogic67 _ _ _ Shared02.fact1126 fact919 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1077 : TopologyByExample.KCSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1118 fact923 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1078 : ¬(T2Space (sp49)) :=
  propLogic30 _ _ _ fact930 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1079 : TopologyByExample.DSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1122 fact932 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1080 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1127 fact936 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1081 : TopologyByExample.SoberSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1123 fact938 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1082 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic30 _ _ _ fact941 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1083 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic30 _ _ _ fact943 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1084 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic30 _ _ _ fact949 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1085 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic30 _ _ _ fact948 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1086 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic30 _ _ _ fact954 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1087 : CompactSpace (sp65) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1088 : CompactSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1120 fact1087 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1089 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic30 _ _ _ fact953 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1090 : ¬(PrespectralSpace (sp49)) :=
  propLogic30 _ _ _ fact958 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1091 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1119 fact960 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic30 _ _ _ fact965 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic30 _ _ _ fact968 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1094 : ¬(Finite (sp49)) :=
  propLogic30 _ _ _ fact970 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1095 : ¬(Countable (sp49)) :=
  propLogic22 _ _ _ Shared02.fact1121 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1096 : ¬(FirstCountableTopology (sp49)) :=
  propLogic30 _ _ _ fact940 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1097 : ¬(SecondCountableTopology (sp49)) :=
  propLogic30 _ _ _ fact947 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1098 : BaireSpace (sp49) :=
  propLogic67 _ _ _ Shared02.fact1116 fact975 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1099 : T0Space (sp49) :=
  propLogic67 _ _ _ Shared02.fact1125 fact977 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1100 : TopologyByExample.TDSpace (sp6) :=
  propLogic28 _ _ _ Shared00.fact395 Shared03.fact511 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1101 : ¬(T1Space (sp6)) :=
  propLogic23 _ _ _ Shared03.fact513 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1102 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1103 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1104 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact506 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1105 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact515 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1106 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact510 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic26 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1108 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic26 _ _ _ fact470 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1109 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic26 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1110 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic26 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1112 : CompactSpace (sp6) :=
  propLogic28 _ _ _ Shared00.fact386 Shared03.fact504 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic26 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1114 : ¬(PrespectralSpace (sp6)) :=
  propLogic26 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact503 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1116 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic26 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1117 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic26 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1118 : ¬(Finite (sp6)) :=
  propLogic26 _ _ _ fact492 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1119 : Countable (sp6) :=
  propLogic28 _ _ _ Shared00.fact388 Shared03.fact505 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1120 : ¬(FirstCountableTopology (sp6)) :=
  propLogic26 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1121 : ¬(SecondCountableTopology (sp6)) :=
  propLogic26 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : BaireSpace (sp6) :=
  propLogic28 _ _ _ Shared00.fact384 Shared03.fact502 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1123 : T0Space (sp6) :=
  propLogic28 _ _ _ Shared00.fact396 Shared03.fact512 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : TopologyByExample.TDSpace (sp13) :=
  propLogic15 _ _ fact330 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1125 : Nonempty (sp32) := by
  have h2358 : Nonempty (OnePoint ℚ) := condition96
  let : Nonempty (OnePoint ℚ) := h2358
  have h2357 : Nonempty (sp32) := inferInstance
  exact h2357
private theorem fact1126 : ¬(T1Space (sp13)) :=
  have _h2359 : Nonempty (sp32) := condition1125
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1127 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2362 : Nonempty (sp32) := condition1125
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1128 : ¬(T2Space (sp13)) :=
  have _h2365 : Nonempty (sp32) := condition1125
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1129 : TopologyByExample.DSpace (sp13) :=
  propLogic15 _ _ fact334 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1130 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic13 _ _ fact335 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1131 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic13 _ _ fact336 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1132 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic12 _ _ fact337 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic33 _ _ _ fact338 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1134 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic13 _ _ fact339 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1135 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic13 _ _ fact340 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1136 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic13 _ _ fact341 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1137 : CompactSpace (sp13) :=
  propLogic15 _ _ fact342 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1138 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic13 _ _ fact343 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1139 : ¬(PrespectralSpace (sp13)) :=
  propLogic13 _ _ fact344 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1140 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic13 _ _ fact345 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1141 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic13 _ _ fact346 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1142 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2394 : Nonempty (sp32) := condition1125
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1143 : ¬(Finite (sp13)) :=
  propLogic13 _ _ fact348 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1144 : Countable (sp13) :=
  propLogic15 _ _ fact349 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1145 : ¬(FirstCountableTopology (sp13)) :=
  propLogic13 _ _ fact350 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1146 : ¬(SecondCountableTopology (sp13)) :=
  propLogic13 _ _ fact351 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1147 : BaireSpace (sp13) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1148 : T0Space (sp13) :=
  propLogic15 _ _ fact353 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1149 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic21 _ _ _ Shared03.fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1150 : ¬(T1Space (sp10)) :=
  propLogic21 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1151 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic21 _ _ _ Shared03.fact977 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1152 : ¬(T2Space (sp10)) :=
  propLogic21 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1153 : TopologyByExample.DSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact523 fact786 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1154 : TopologyByExample.SoberSpace (sp29) :=
  propLogic27 _ _ _ Shared00.fact394 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1155 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic3 _ _ fact1154 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp29)))
private theorem fact1156 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact525 fact1155 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1157 : TopologyByExample.SoberSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact524 fact1154 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic21 _ _ _ Shared03.fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1159 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  have _h2430 : Nonempty (sp66) := condition781
  have _h2431 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic32 _ _ _ _ _ fact470 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1160 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic24 _ _ _ fact1159 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1161 : ¬(TopologyByExample.BSpace (sp29)) :=
  have _h2436 : Nonempty (sp66) := condition781
  have _h2437 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact473 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1162 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic24 _ _ _ fact1161 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1163 : ¬(TopologyByExample.CSpace (sp29)) :=
  have _h2442 : Nonempty (sp66) := condition781
  have _h2443 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact472 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic24 _ _ _ fact1163 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1165 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic24 _ _ _ fact794 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1166 : CompactSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact533 fact796 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1167 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic24 _ _ _ fact798 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1168 : ¬(PrespectralSpace (sp10)) :=
  propLogic24 _ _ _ fact800 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1169 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic24 _ _ _ fact802 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1170 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic24 _ _ _ fact804 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1171 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic21 _ _ _ Shared03.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1172 : ¬(Finite (sp10)) :=
  propLogic21 _ _ _ Shared03.fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1173 : Countable (sp29) :=
  propLogic27 _ _ _ Shared00.fact388 Shared03.fact346 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1174 : Countable (sp10) :=
  propLogic29 _ _ _ Shared03.fact118 fact1173 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1175 : ¬(FirstCountableTopology (sp29)) :=
  have _h2468 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic31 _ _ Shared00.fact391 («conditional_rule.product-first-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1176 : ¬(FirstCountableTopology (sp10)) :=
  propLogic24 _ _ _ fact1175 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1177 : ¬(SecondCountableTopology (sp29)) :=
  have _h2473 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic31 _ _ Shared00.fact393 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1178 : ¬(SecondCountableTopology (sp10)) :=
  propLogic24 _ _ _ fact1177 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1179 : BaireSpace (sp10) :=
  propLogic29 _ _ _ Shared00.fact337 fact811 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1180 : T0Space (sp10) :=
  propLogic29 _ _ _ Shared03.fact67 fact813 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact1181 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2481 : Nonempty (sp66) := condition781
  have _h2482 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic88 _ _ _ Shared03.fact350 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1182 : ¬(T2Space (sp29)) :=
  have _h2485 : Nonempty (sp66) := condition781
  have _h2486 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact357 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1183 : ¬(AlexandrovDiscrete (sp29)) :=
  have _h2489 : Nonempty (sp66) := condition781
  have _h2490 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic22 _ _ _ fact468 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1184 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2493 : Nonempty (sp66) := condition781
  have _h2494 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact360 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1185 : ¬(Finite (sp29)) :=
  have _h2497 : Nonempty (sp66) := condition781
  have _h2498 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition389
  propLogic30 _ _ _ Shared03.fact348 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1186 : TopologyByExample.TDSpace (sp42) :=
  propLogic67 _ _ _ Shared00.fact395 Shared03.fact734 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1187 : T1Space (sp42) :=
  propLogic67 _ _ _ Shared00.fact389 Shared03.fact733 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1188 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic22 _ _ _ Shared00.fact392 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1189 : ¬(T2Space (sp42)) :=
  propLogic22 _ _ _ Shared00.fact397 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1190 : TopologyByExample.DSpace (sp42) :=
  propLogic67 _ _ _ Shared00.fact390 Shared03.fact755 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1191 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic67 _ _ _ Shared00.fact398 Shared01.fact1287 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1192 : TopologyByExample.SoberSpace (sp42) :=
  propLogic67 _ _ _ Shared00.fact394 Shared03.fact763 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1193 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic22 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1194 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic22 _ _ _ fact470 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic22 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic22 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1197 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1198 : CompactSpace (sp42) :=
  propLogic67 _ _ _ Shared00.fact386 Shared02.fact876 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1199 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1200 : ¬(PrespectralSpace (sp42)) :=
  propLogic22 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1201 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic30 _ _ _ Shared03.fact745 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1203 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic22 _ _ _ Shared00.fact399 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1204 : ¬(Finite (sp42)) :=
  propLogic22 _ _ _ fact492 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1205 : Countable (sp42) :=
  propLogic67 _ _ _ Shared00.fact388 Shared03.fact753 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1206 : ¬(FirstCountableTopology (sp42)) :=
  propLogic22 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1207 : ¬(SecondCountableTopology (sp42)) :=
  propLogic22 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1208 : BaireSpace (sp42) :=
  propLogic67 _ _ _ Shared00.fact384 Shared03.fact742 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1209 : T0Space (sp42) :=
  propLogic67 _ _ _ Shared00.fact396 Shared03.fact766 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1210 : TopologyByExample.TDSpace (sp44) :=
  propLogic28 _ _ _ Shared03.fact296 fact920 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1211 : T1Space (sp44) :=
  propLogic28 _ _ _ Shared03.fact292 fact919 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1212 : TopologyByExample.KCSpace (sp44) :=
  propLogic28 _ _ _ Shared03.fact284 fact923 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1213 : ¬(T2Space (sp44)) :=
  propLogic23 _ _ _ fact930 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1214 : TopologyByExample.DSpace (sp44) :=
  propLogic28 _ _ _ Shared03.fact293 fact932 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1215 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic28 _ _ _ Shared03.fact299 fact936 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1216 : TopologyByExample.SoberSpace (sp44) :=
  propLogic28 _ _ _ Shared03.fact289 fact938 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1217 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic26 _ _ _ Shared03.fact276 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1218 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1219 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact279 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1220 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact278 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1221 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1222 : ¬(CompactSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact287 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1223 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact275 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1224 : ¬(PrespectralSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1225 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic28 _ _ _ Shared03.fact285 fact960 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1226 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact295 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1227 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic23 _ _ _ fact968 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1228 : ¬(Finite (sp44)) :=
  propLogic26 _ _ _ Shared03.fact294 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1229 : Countable (sp44) :=
  propLogic28 _ _ _ Shared03.fact291 fact945 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1230 : ¬(FirstCountableTopology (sp44)) :=
  propLogic23 _ _ _ fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1231 : ¬(SecondCountableTopology (sp44)) :=
  propLogic23 _ _ _ fact947 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1232 : BaireSpace (sp44) :=
  propLogic28 _ _ _ Shared03.fact281 fact975 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1233 : T0Space (sp44) :=
  propLogic28 _ _ _ Shared03.fact298 fact977 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp65)))
private theorem fact1234 : TopologyByExample.TDSpace (sp41) :=
  propLogic67 _ _ _ Shared00.fact395 Shared03.fact674 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1235 : ¬(T1Space (sp41)) :=
  propLogic30 _ _ _ Shared03.fact677 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1236 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact1019 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1237 : ¬(T2Space (sp41)) :=
  propLogic30 _ _ _ Shared03.fact1037 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact661 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact671 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact672 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic22 _ _ _ fact468 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic22 _ _ _ fact470 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic22 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic22 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic22 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : CompactSpace (sp41) :=
  propLogic67 _ _ _ Shared00.fact386 Shared01.fact270 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic22 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : ¬(PrespectralSpace (sp41)) :=
  propLogic22 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic67 _ _ _ Shared00.fact385 Shared01.fact269 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic22 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact1041 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : ¬(Finite (sp41)) :=
  propLogic30 _ _ _ Shared03.fact1015 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : Countable (sp41) :=
  propLogic67 _ _ _ Shared00.fact388 Shared03.fact667 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(FirstCountableTopology (sp41)) :=
  propLogic22 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(SecondCountableTopology (sp41)) :=
  propLogic22 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : BaireSpace (sp41) :=
  propLogic67 _ _ _ Shared00.fact384 Shared03.fact657 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : T0Space (sp41) :=
  propLogic67 _ _ _ Shared00.fact396 Shared03.fact670 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : TopologyByExample.TDSpace (sp46) :=
  propLogic15 _ _ fact547 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1259 : ¬(T1Space (sp46)) :=
  have _h2647 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2650 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1261 : ¬(T2Space (sp46)) :=
  have _h2653 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1262 : TopologyByExample.DSpace (sp46) :=
  propLogic15 _ _ fact553 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic13 _ _ fact555 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic13 _ _ fact557 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic12 _ _ fact559 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic33 _ _ _ fact561 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic13 _ _ fact563 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic13 _ _ fact565 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1269 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic13 _ _ fact567 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1270 : CompactSpace (sp46) :=
  propLogic15 _ _ fact594 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1271 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic13 _ _ fact570 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1272 : ¬(PrespectralSpace (sp46)) :=
  propLogic13 _ _ fact572 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic15 _ _ fact574 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic13 _ _ fact576 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2682 : Nonempty (sp67) := condition549
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1276 : ¬(Finite (sp46)) :=
  propLogic13 _ _ fact579 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1277 : Countable (sp46) :=
  propLogic15 _ _ fact581 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1278 : ¬(FirstCountableTopology (sp46)) :=
  propLogic13 _ _ fact583 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1279 : ¬(SecondCountableTopology (sp46)) :=
  propLogic13 _ _ fact585 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1280 : BaireSpace (sp46) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1281 : T0Space (sp46) :=
  propLogic15 _ _ fact589 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1282 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1283 : ¬(T1Space (sp43)) :=
  propLogic26 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact977 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1285 : ¬(T2Space (sp43)) :=
  propLogic26 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1286 : TopologyByExample.DSpace (sp43) :=
  propLogic28 _ _ _ Shared03.fact523 Shared00.fact390 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1287 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic28 _ _ _ Shared03.fact525 Shared00.fact398 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1288 : TopologyByExample.SoberSpace (sp43) :=
  propLogic28 _ _ _ Shared03.fact524 Shared00.fact394 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic26 _ _ _ Shared03.fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic23 _ _ _ fact470 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic23 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic23 _ _ _ fact472 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic23 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1294 : CompactSpace (sp43) :=
  propLogic28 _ _ _ Shared03.fact533 Shared00.fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic23 _ _ _ fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1296 : ¬(PrespectralSpace (sp43)) :=
  propLogic23 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic28 _ _ _ Shared03.fact86 Shared00.fact385 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic23 _ _ _ fact487 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1300 : ¬(Finite (sp43)) :=
  propLogic26 _ _ _ Shared03.fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1301 : Countable (sp43) :=
  propLogic28 _ _ _ Shared03.fact118 Shared00.fact388 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1302 : ¬(FirstCountableTopology (sp43)) :=
  propLogic23 _ _ _ Shared00.fact391 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1303 : ¬(SecondCountableTopology (sp43)) :=
  propLogic23 _ _ _ Shared00.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1304 : BaireSpace (sp43) :=
  propLogic28 _ _ _ Shared00.fact337 Shared00.fact384 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1305 : T0Space (sp43) :=
  propLogic28 _ _ _ Shared03.fact67 Shared00.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic23 _ _ _ Shared01.fact909 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1307 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic24 _ _ _ fact1306 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1308 : ¬(T1Space (sp8)) :=
  propLogic26 _ _ _ Shared03.fact382 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1309 : ¬(T1Space (sp2)) :=
  propLogic24 _ _ _ fact1308 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1310 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact375 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic24 _ _ _ fact1310 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1312 : ¬(T2Space (sp8)) :=
  propLogic26 _ _ _ Shared03.fact383 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1313 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact1312 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1314 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact372 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1315 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic24 _ _ _ fact1314 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1316 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1317 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic24 _ _ _ fact1316 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1319 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic24 _ _ _ fact1318 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1320 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic23 _ _ _ Shared01.fact884 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic24 _ _ _ fact1320 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1322 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact376 Shared01.fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1323 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact861 fact1322 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1324 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic23 _ _ _ Shared01.fact887 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1325 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic24 _ _ _ fact1324 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1326 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic21 _ _ _ Shared03.fact582 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1327 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact370 Shared01.fact901 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1328 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact597 fact1327 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1329 : CompactSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact367 Shared01.fact898 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1330 : CompactSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact594 fact1329 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1331 : LocallyCompactSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact369 Shared01.fact905 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1332 : LocallyCompactSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact587 fact1331 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1333 : ¬(PrespectralSpace (sp8)) :=
  propLogic23 _ _ _ Shared01.fact899 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1334 : ¬(PrespectralSpace (sp2)) :=
  propLogic24 _ _ _ fact1333 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1335 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic23 _ _ _ Shared01.fact895 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1336 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic24 _ _ _ fact1335 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic23 _ _ _ Shared01.fact906 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1338 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic24 _ _ _ fact1337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1339 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact385 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1340 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic24 _ _ _ fact1339 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1341 : ¬(Finite (sp8)) :=
  propLogic26 _ _ _ Shared03.fact373 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1342 : ¬(Finite (sp2)) :=
  propLogic24 _ _ _ fact1341 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1343 : ¬(Countable (sp8)) :=
  propLogic26 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1344 : ¬(Countable (sp2)) :=
  propLogic24 _ _ _ fact1343 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1345 : FirstCountableTopology (sp8) :=
  propLogic28 _ _ _ Shared03.fact374 Shared01.fact904 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1346 : FirstCountableTopology (sp2) :=
  propLogic29 _ _ _ Shared03.fact601 fact1345 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1347 : ¬(SecondCountableTopology (sp8)) :=
  propLogic26 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1348 : ¬(SecondCountableTopology (sp2)) :=
  propLogic24 _ _ _ fact1347 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1349 : BaireSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact363 Shared01.fact893 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1350 : BaireSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact848 fact1349 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1351 : T0Space (sp8) :=
  propLogic28 _ _ _ Shared03.fact377 Shared01.fact910 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1352 : T0Space (sp2) :=
  propLogic29 _ _ _ Shared03.fact577 fact1351 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1353 : TopologyByExample.CSpace (sp8) :=
  propLogic28 _ _ _ Shared03.fact364 Shared01.fact894 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1354 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic23 _ _ _ fact668 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1355 : ¬(T1Space (sp9)) :=
  propLogic26 _ _ _ Shared02.fact827 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic26 _ _ _ Shared02.fact812 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1357 : ¬(T2Space (sp9)) :=
  propLogic26 _ _ _ Shared02.fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1358 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact372 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1359 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic23 _ _ _ fact1358 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1360 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1361 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic23 _ _ _ fact1360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1362 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1363 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic23 _ _ _ fact1362 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1364 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic23 _ _ _ fact676 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1365 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic28 _ _ _ Shared01.fact1254 fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1366 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic23 _ _ _ fact680 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1367 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic23 _ _ _ fact682 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1368 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic28 _ _ _ Shared03.fact1077 fact684 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1369 : CompactSpace (sp9) :=
  propLogic28 _ _ _ Shared02.fact199 fact686 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1370 : LocallyCompactSpace (sp9) :=
  propLogic28 _ _ _ Shared03.fact1076 fact688 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1371 : PrespectralSpace (sp9) :=
  propLogic28 _ _ _ Shared03.fact1073 fact690 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1372 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic26 _ _ _ Shared03.fact1068 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1373 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1374 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic26 _ _ _ Shared02.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1375 : ¬(Finite (sp9)) :=
  propLogic26 _ _ _ Shared02.fact807 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1376 : ¬(Countable (sp9)) :=
  propLogic23 _ _ _ fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1377 : FirstCountableTopology (sp9) :=
  propLogic28 _ _ _ Shared03.fact1086 fact700 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1378 : ¬(SecondCountableTopology (sp9)) :=
  propLogic23 _ _ _ fact702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1379 : BaireSpace (sp25) :=
  propLogic28 _ _ _ Shared03.fact848 Shared03.fact363 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1380 : BaireSpace (sp9) :=
  propLogic28 _ _ _ Shared03.fact1064 fact1379 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1381 : T0Space (sp9) :=
  propLogic28 _ _ _ Shared03.fact1104 fact705 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1382 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic23 _ _ _ Shared02.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1383 : ¬(T1Space (sp12)) :=
  propLogic26 _ _ _ Shared03.fact382 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1384 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic26 _ _ _ Shared03.fact375 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1385 : ¬(T2Space (sp12)) :=
  propLogic26 _ _ _ Shared03.fact383 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1386 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic26 _ _ _ Shared03.fact372 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1387 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic26 _ _ _ Shared03.fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic26 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1389 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic23 _ _ _ Shared00.fact631 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1390 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact376 Shared00.fact646 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1391 : TopologyByExample.BSpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact362 Shared00.fact632 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1392 : TopologyByExample.CSpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact364 Shared00.fact634 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1393 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact370 Shared02.fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1394 : CompactSpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact367 Shared02.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1395 : LocallyCompactSpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact369 Shared02.fact235 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1396 : PrespectralSpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact368 Shared00.fact637 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1397 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic23 _ _ _ Shared02.fact196 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic23 _ _ _ Shared02.fact240 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic26 _ _ _ Shared03.fact385 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : ¬(Finite (sp12)) :=
  propLogic26 _ _ _ Shared03.fact373 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : ¬(Countable (sp12)) :=
  propLogic26 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : FirstCountableTopology (sp12) :=
  propLogic28 _ _ _ Shared03.fact374 Shared01.fact1236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : ¬(SecondCountableTopology (sp12)) :=
  propLogic26 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : BaireSpace (sp12) :=
  propLogic28 _ _ _ Shared03.fact363 Shared01.fact1229 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : T0Space (sp12) :=
  propLogic28 _ _ _ Shared03.fact377 Shared02.fact257 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : TopologyByExample.TDSpace (sp38) :=
  propLogic28 _ _ _ Shared01.fact810 Shared03.fact381 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1407 : ¬(T1Space (sp38)) :=
  propLogic23 _ _ _ Shared03.fact382 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic23 _ _ _ Shared03.fact375 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1409 : ¬(T2Space (sp38)) :=
  propLogic23 _ _ _ Shared03.fact383 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1410 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic23 _ _ _ Shared03.fact372 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1411 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic23 _ _ _ Shared03.fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1412 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic23 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1413 : AlexandrovDiscrete (sp38) :=
  propLogic28 _ _ _ Shared03.fact1071 Shared03.fact361 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1414 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic28 _ _ _ Shared01.fact1254 Shared03.fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1415 : TopologyByExample.BSpace (sp38) :=
  propLogic28 _ _ _ Shared03.fact1072 Shared03.fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1416 : TopologyByExample.CSpace (sp38) :=
  propLogic28 _ _ _ Shared03.fact1091 Shared03.fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1417 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic28 _ _ _ Shared03.fact1077 Shared03.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1418 : CompactSpace (sp38) :=
  propLogic28 _ _ _ Shared02.fact199 Shared03.fact367 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1419 : LocallyCompactSpace (sp38) :=
  propLogic28 _ _ _ Shared03.fact1076 Shared03.fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1420 : PrespectralSpace (sp38) :=
  propLogic28 _ _ _ Shared03.fact1073 Shared03.fact368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1421 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic26 _ _ _ Shared03.fact1068 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1423 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic23 _ _ _ Shared03.fact385 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1424 : ¬(Finite (sp38)) :=
  propLogic23 _ _ _ Shared03.fact373 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1425 : ¬(Countable (sp38)) :=
  propLogic23 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1426 : FirstCountableTopology (sp38) :=
  propLogic28 _ _ _ Shared03.fact1086 Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1427 : ¬(SecondCountableTopology (sp38)) :=
  propLogic23 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1428 : BaireSpace (sp38) :=
  propLogic28 _ _ _ Shared03.fact1064 Shared03.fact363 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1429 : T0Space (sp38) :=
  propLogic28 _ _ _ Shared03.fact1104 Shared03.fact377 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1430 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic24 _ _ _ fact668 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1431 : ¬(T1Space (sp25)) :=
  propLogic23 _ _ _ Shared03.fact382 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1432 : ¬(T1Space (sp4)) :=
  propLogic24 _ _ _ fact1431 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1433 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact375 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1434 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic24 _ _ _ fact1433 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1435 : ¬(T2Space (sp25)) :=
  propLogic23 _ _ _ Shared03.fact383 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1436 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact1435 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1437 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic24 _ _ _ fact1358 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1438 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic24 _ _ _ fact1360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1439 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic24 _ _ _ fact1362 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1440 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic24 _ _ _ fact676 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1441 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic29 _ _ _ Shared02.fact1001 fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1442 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic24 _ _ _ fact680 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1443 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic24 _ _ _ fact682 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1444 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic29 _ _ _ Shared02.fact985 fact684 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1445 : CompactSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact897 fact686 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1446 : LocallyCompactSpace (sp4) :=
  propLogic29 _ _ _ Shared02.fact959 fact688 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1447 : ¬(PrespectralSpace (sp4)) :=
  propLogic21 _ _ _ Shared02.fact952 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1448 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic29 _ _ _ Shared02.fact975 fact692 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1449 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic21 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1450 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact385 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1451 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic24 _ _ _ fact1450 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1452 : ¬(Finite (sp25)) :=
  propLogic23 _ _ _ Shared03.fact373 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1453 : ¬(Finite (sp4)) :=
  propLogic24 _ _ _ fact1452 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1454 : ¬(Countable (sp4)) :=
  propLogic24 _ _ _ fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1455 : FirstCountableTopology (sp4) :=
  propLogic29 _ _ _ Shared01.fact903 fact700 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1456 : ¬(SecondCountableTopology (sp4)) :=
  propLogic24 _ _ _ fact702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1457 : BaireSpace (sp4) :=
  propLogic29 _ _ _ Shared02.fact963 fact1379 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1458 : T0Space (sp4) :=
  propLogic29 _ _ _ Shared02.fact947 fact705 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp25)))
private theorem fact1459 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact990 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1460 : ¬(T1Space (sp26)) :=
  propLogic23 _ _ _ Shared03.fact382 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1461 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic23 _ _ _ Shared03.fact375 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1462 : ¬(T2Space (sp26)) :=
  propLogic23 _ _ _ Shared03.fact383 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1463 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic23 _ _ _ Shared03.fact372 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1464 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic23 _ _ _ Shared03.fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1465 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic23 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1466 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic26 _ _ _ Shared02.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1467 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic28 _ _ _ Shared02.fact1001 Shared03.fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1468 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact953 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1469 : TopologyByExample.CSpace (sp26) :=
  propLogic28 _ _ _ Shared02.fact958 Shared03.fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1470 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic28 _ _ _ Shared02.fact985 Shared03.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1471 : CompactSpace (sp26) :=
  propLogic28 _ _ _ Shared01.fact897 Shared03.fact367 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1472 : LocallyCompactSpace (sp26) :=
  propLogic28 _ _ _ Shared02.fact959 Shared03.fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1473 : ¬(PrespectralSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact952 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1474 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic28 _ _ _ Shared02.fact975 Shared03.fact366 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1475 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic26 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1476 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic23 _ _ _ Shared03.fact385 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1477 : ¬(Finite (sp26)) :=
  propLogic23 _ _ _ Shared03.fact373 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1478 : ¬(Countable (sp26)) :=
  propLogic23 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1479 : FirstCountableTopology (sp26) :=
  propLogic28 _ _ _ Shared01.fact903 Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1480 : ¬(SecondCountableTopology (sp26)) :=
  propLogic23 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1481 : BaireSpace (sp26) :=
  propLogic28 _ _ _ Shared02.fact963 Shared03.fact363 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1482 : T0Space (sp26) :=
  propLogic28 _ _ _ Shared02.fact947 Shared03.fact377 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : TopologyByExample.ScatteredSpace (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1484 : T0Space (sp53) :=
  propLogic3 _ _ fact1483 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp53)))
private theorem fact1485 : AlexandrovDiscrete (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1486 : TopologyByExample.TDSpace (sp53) :=
  propLogic6 _ _ _ fact1484 fact1485 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp53)))
private theorem fact1487 : PreirreducibleSpace (sp53) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1488 : ∀ S : Set (Set (sp53)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact1487 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp53)))
private theorem fact1489 : ¬(Countable (sp53)) :=
  have h3110 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3110
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3110
    exact (not_countable))
private theorem fact1490 : ¬(DiscreteTopology (sp53)) :=
  propLogic34 _ _ _ fact1488 fact1489 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp53)) (h1 := h1))
private theorem fact1491 : ¬(T1Space (sp53)) :=
  propLogic54 _ _ _ fact1485 fact1490 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp53)))
private theorem fact1492 : FirstCountableTopology (sp53) :=
  propLogic3 _ _ fact1485 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp53)))
private theorem fact1493 : ¬(Finite (sp53)) :=
  have h3120 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3120
  have h3121 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3120
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3121
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3120
    let h_infinite := h3121
    exact (Infinite.not_finite))
private theorem fact1494 : ¬(Subsingleton (sp53)) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp53)))
private theorem fact1495 : ¬(T2Space (sp53)) :=
  propLogic54 _ _ _ fact1487 fact1494 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp53)))
private theorem fact1496 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp53)) :=
  propLogic54 _ _ _ fact1492 fact1495 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp53)))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic1 _ _ fact1496 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp53)))
private theorem fact1498 : TopologyByExample.DSpace (sp53) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1499 : TopologyByExample.BSpace (sp53) :=
  propLogic3 _ _ fact1485 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp53)))
private theorem fact1500 : TopologyByExample.CSpace (sp53) :=
  propLogic3 _ _ fact1499 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp53)))
private theorem fact1501 : TopologyByExample.SoberSpace (sp53) :=
  propLogic41 _ _ _ fact1500 fact1498 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp53)))
private theorem fact1502 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic3 _ _ fact1501 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact1503 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic41 _ _ _ fact1500 fact1498 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp53)))
private theorem fact1504 : LocallyCompactSpace (sp53) :=
  propLogic3 _ _ fact1485 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp53)))
private theorem fact1505 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic0 _ _ fact1504 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp53)))
private theorem fact1506 : ¬(LindelofSpace (sp53)) :=
  have h3143 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3143
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3143
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1507 : ¬(SigmaCompactSpace (sp53)) :=
  propLogic2 _ _ fact1506 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp53)))
private theorem fact1508 : ¬(CompactSpace (sp53)) :=
  propLogic1 _ _ fact1507 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp53)))
private theorem fact1509 : PrespectralSpace (sp53) :=
  propLogic3 _ _ fact1499 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp53)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp53) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic123 _ _ _ _ fact1485 fact1498 fact1493 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp53)))
private theorem fact1512 : LocallyConnectedSpace (sp53) :=
  propLogic3 _ _ fact1487 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp53)))
private theorem fact1513 : ¬(TopologyByExample.CountablyMetacompactSpace (sp53)) :=
  have h3156 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3156
  have h3157 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3156
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3157
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3156
    let h_infinite := h3157
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1514 : ¬(TopologyByExample.CountablyParacompactSpace (sp53)) :=
  propLogic2 _ _ fact1513 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp53)))
private theorem fact1515 : ¬(PerfectlyNormalSpace (sp53)) :=
  propLogic2 _ _ fact1514 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp53)))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic54 _ _ _ fact1512 fact1515 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp53)))
private theorem fact1517 : ¬(SecondCountableTopology (sp53)) :=
  propLogic2 _ _ fact1506 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp53)))
private theorem fact1518 : BaireSpace (sp53) :=
  propLogic0 _ _ fact1483 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp53)))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact491 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1520 : ¬(T1Space (sp31)) :=
  propLogic23 _ _ _ Shared03.fact382 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic23 _ _ _ Shared03.fact375 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1522 : ¬(T2Space (sp31)) :=
  propLogic23 _ _ _ Shared03.fact383 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1523 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic23 _ _ _ Shared03.fact372 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic23 _ _ _ Shared03.fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic23 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic26 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1527 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact496 Shared03.fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1528 : TopologyByExample.BSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact478 Shared03.fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1529 : TopologyByExample.CSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact479 Shared03.fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1530 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact488 Shared03.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1531 : CompactSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact486 Shared03.fact367 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1532 : LocallyCompactSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact480 Shared03.fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1533 : PrespectralSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact487 Shared03.fact368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1534 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact485 Shared03.fact366 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1535 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact495 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic23 _ _ _ Shared03.fact385 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1537 : ¬(Finite (sp31)) :=
  propLogic23 _ _ _ Shared03.fact373 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1538 : ¬(Countable (sp31)) :=
  propLogic23 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1539 : FirstCountableTopology (sp31) :=
  propLogic28 _ _ _ Shared03.fact490 Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1540 : ¬(SecondCountableTopology (sp31)) :=
  propLogic23 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1541 : BaireSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact484 Shared03.fact363 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1542 : T0Space (sp31) :=
  propLogic28 _ _ _ Shared03.fact474 Shared03.fact377 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1543 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1544 : ¬(T1Space (sp34)) :=
  propLogic22 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact977 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1546 : ¬(T2Space (sp34)) :=
  propLogic22 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1547 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact372 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1548 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1549 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1550 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic22 _ _ _ Shared03.fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1551 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact980 Shared03.fact376 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1552 : TopologyByExample.BSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact101 Shared03.fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1553 : TopologyByExample.CSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact102 Shared03.fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1554 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact104 Shared03.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1555 : CompactSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact533 Shared03.fact367 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1556 : LocallyCompactSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact103 Shared03.fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1557 : PrespectralSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact536 Shared03.fact368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1558 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact86 Shared03.fact366 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1559 : TopologicalSpace.NoetherianSpace (sp34) :=
  propLogic67 _ _ _ Shared03.fact85 Shared03.fact365 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1561 : ¬(Finite (sp34)) :=
  propLogic22 _ _ _ Shared03.fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1562 : ¬(Countable (sp34)) :=
  propLogic30 _ _ _ Shared03.fact371 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1563 : FirstCountableTopology (sp34) :=
  propLogic67 _ _ _ Shared03.fact551 Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1564 : ¬(SecondCountableTopology (sp34)) :=
  propLogic30 _ _ _ Shared03.fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1565 : BaireSpace (sp34) :=
  propLogic67 _ _ _ Shared00.fact337 Shared03.fact363 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1566 : T0Space (sp34) :=
  propLogic67 _ _ _ Shared03.fact67 Shared03.fact377 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1567 : TopologyByExample.TDSpace (sp64) :=
  propLogic48 _ _ Shared02.fact491 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1568 : Nonempty ℝ := by
  have h3265 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h3265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1569 : Nonempty (ℝ × ℝ) := by
  have h3266 : Nonempty ℝ := condition1568
  let : Nonempty ℝ := h3266
  have h3267 : Nonempty ℝ := condition1568
  let : Nonempty ℝ := h3267
  have h3264 : Nonempty (ℝ × ℝ) := inferInstance
  exact h3264
private theorem fact1570 : ¬(T1Space (sp64)) :=
  have _h3268 : Nonempty (ℝ × ℝ) := condition1569
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3271 : Nonempty (ℝ × ℝ) := condition1569
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1572 : ¬(T2Space (sp64)) :=
  have _h3274 : Nonempty (ℝ × ℝ) := condition1569
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1573 : TopologyByExample.DSpace (sp64) :=
  propLogic48 _ _ Shared02.fact477 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1574 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic48 _ _ Shared02.fact495 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1575 : TopologyByExample.SoberSpace (sp64) :=
  propLogic48 _ _ Shared02.fact490 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic31 _ _ Shared02.fact449 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1577 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic98 _ _ _ Shared02.fact487 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic52 _ _ Shared02.fact456 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic52 _ _ Shared02.fact465 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1580 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic48 _ _ Shared02.fact472 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1581 : ¬(CompactSpace (sp64)) :=
  propLogic52 _ _ Shared02.fact469 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1582 : LocallyCompactSpace (sp64) :=
  propLogic48 _ _ Shared02.fact483 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1583 : ¬(PrespectralSpace (sp64)) :=
  propLogic52 _ _ Shared02.fact470 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1584 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic48 _ _ Shared02.fact468 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic52 _ _ Shared02.fact485 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3303 : Nonempty (ℝ × ℝ) := condition1569
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1587 : ¬(Finite (sp64)) :=
  propLogic52 _ _ Shared02.fact479 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1588 : ¬(Countable (sp64)) :=
  propLogic52 _ _ Shared02.fact475 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1589 : FirstCountableTopology (sp64) :=
  propLogic48 _ _ Shared02.fact482 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1590 : SecondCountableTopology (sp64) :=
  propLogic48 _ _ Shared02.fact488 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1591 : BaireSpace (sp64) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1592 : T0Space (sp64) :=
  propLogic48 _ _ Shared02.fact493 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1593 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact843 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1594 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic22 _ _ _ fact1593 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1595 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact845 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1596 : ¬(T1Space (sp17)) :=
  propLogic22 _ _ _ fact1595 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1597 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact16 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1598 : ¬(T2Space (sp17)) :=
  propLogic30 _ _ _ Shared02.fact23 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1599 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact831 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1600 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic22 _ _ _ fact1599 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1601 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact160 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1602 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact161 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1603 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1604 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact150 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1605 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact73 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1606 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1607 : RegularSpace (OnePoint ℕ) :=
  propLogic101 _ _ _ _ Shared02.fact703 Shared01.fact68 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact1608 : CompactSpace (OnePoint ℕ) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1609 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic3 _ _ fact1608 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1610 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic27 _ _ _ fact1607 fact1609 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1611 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact1610 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint ℕ)))
private theorem fact1612 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1611 Shared02.fact716 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1613 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic67 _ _ _ fact1612 Shared03.fact829 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1614 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic67 _ _ _ fact1613 Shared03.fact110 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1615 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic125 _ _ _ Shared02.fact708 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1616 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ _ fact1615 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1617 : ¬(CompactSpace (sp17)) :=
  propLogic22 _ _ _ fact1616 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1618 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1610 Shared02.fact713 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1619 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic67 _ _ _ fact1618 Shared03.fact828 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1620 : LocallyCompactSpace (sp17) :=
  propLogic67 _ _ _ fact1619 Shared03.fact109 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1621 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ Shared03.fact822 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1622 : ¬(PrespectralSpace (sp17)) :=
  propLogic22 _ _ _ fact1621 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1623 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ Shared02.fact703 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1624 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1623 Shared01.fact49 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1625 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic67 _ _ _ fact1624 Shared03.fact826 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1626 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic67 _ _ _ fact1625 Shared02.fact6 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1627 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic125 _ _ _ Shared01.fact63 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1628 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ _ fact1627 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1629 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic22 _ _ _ fact1628 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1630 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact25 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1631 : ¬(Finite (sp17)) :=
  propLogic30 _ _ _ Shared02.fact14 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1632 : Countable (OnePoint ℕ) :=
  propLogic48 _ _ Shared01.fact56 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact1633 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1632 Shared01.fact56 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1634 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic67 _ _ _ fact1633 Shared03.fact830 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1635 : Countable (sp17) :=
  propLogic67 _ _ _ fact1634 Shared03.fact120 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1636 : ¬(FirstCountableTopology (sp17)) :=
  propLogic30 _ _ _ Shared03.fact134 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1637 : ¬(SecondCountableTopology (sp17)) :=
  propLogic30 _ _ _ Shared03.fact155 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1638 : ¬(BaireSpace (sp17)) :=
  propLogic30 _ _ _ Shared02.fact4 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1639 : T0Space (OnePoint ℕ) :=
  propLogic48 _ _ Shared02.fact732 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact1640 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1639 Shared02.fact732 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1641 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic67 _ _ _ fact1640 Shared03.fact834 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1642 : T0Space (sp17) :=
  propLogic67 _ _ _ fact1641 Shared03.fact171 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1643 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic22 _ _ _ fact1593 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1644 : ¬(T1Space (sp40)) :=
  propLogic22 _ _ _ fact1595 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1645 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic30 _ _ _ Shared02.fact676 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1646 : ¬(T2Space (sp40)) :=
  propLogic30 _ _ _ Shared02.fact687 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1647 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic22 _ _ _ fact1599 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact393 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1649 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact394 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1650 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic30 _ _ _ Shared03.fact389 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1651 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact425 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1652 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact396 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1653 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact395 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1654 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic67 _ _ _ fact1613 Shared03.fact411 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1655 : ¬(CompactSpace (sp40)) :=
  propLogic22 _ _ _ fact1616 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1656 : LocallyCompactSpace (sp40) :=
  propLogic67 _ _ _ fact1619 Shared03.fact410 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1657 : ¬(PrespectralSpace (sp40)) :=
  propLogic22 _ _ _ fact1621 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1658 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic67 _ _ _ fact1625 Shared03.fact406 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1659 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic22 _ _ _ fact1628 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1660 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic30 _ _ _ Shared02.fact691 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : ¬(Finite (sp40)) :=
  propLogic30 _ _ _ Shared03.fact417 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1662 : Countable (sp40) :=
  propLogic67 _ _ _ fact1634 Shared03.fact398 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1663 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3462 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3461 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic103 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared01.fact56 Shared02.fact697 h3462
    exact h3461
private theorem fact1664 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic48 _ _ Shared01.fact58 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1665 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3465 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3460 : FirstCountableTopology (OnePoint ℕ) := propLogic6 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1663 fact1664 h3465
    exact h3460
private theorem fact1666 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1665 Shared02.fact723 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1667 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic67 _ _ _ fact1666 Shared03.fact837 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1668 : FirstCountableTopology (sp40) :=
  propLogic67 _ _ _ fact1667 Shared03.fact420 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1669 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic104 _ _ _ _ _ _ _ _ Shared02.fact697 Shared01.fact56 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1670 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic3 _ _ fact1669 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1671 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1670 Shared02.fact722 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1672 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic67 _ _ _ fact1671 Shared03.fact836 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1673 : SecondCountableTopology (sp40) :=
  propLogic67 _ _ _ fact1672 Shared03.fact419 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1674 : ¬(BaireSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact402 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1675 : T0Space (sp40) :=
  propLogic67 _ _ _ fact1641 Shared03.fact430 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1676 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact80 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1677 : ¬(T1Space (sp24)) :=
  propLogic26 _ _ _ Shared00.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1678 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact71 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1679 : ¬(T2Space (sp24)) :=
  propLogic26 _ _ _ Shared00.fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1680 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact62 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1681 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact84 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1682 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1683 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ _ Shared00.fact47 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1684 : T1Space (OnePoint ℕ) :=
  propLogic48 _ _ Shared02.fact719 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1685 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact1684 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1686 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic12 _ _ Shared02.fact708 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1687 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic17 _ _ _ fact1684 fact1686 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1688 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1685 fact1687 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1689 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic126 _ _ _ fact1688 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1690 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic23 _ _ _ fact1689 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1691 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact48 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1692 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1685 fact1687 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1693 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic126 _ _ _ fact1692 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1694 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic23 _ _ _ fact1693 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1695 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic28 _ _ _ Shared00.fact58 fact1612 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1696 : ¬(CompactSpace (sp24)) :=
  propLogic23 _ _ _ fact1615 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1697 : LocallyCompactSpace (sp24) :=
  propLogic28 _ _ _ Shared00.fact72 fact1618 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1698 : ¬(PrespectralSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact54 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1699 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic28 _ _ _ Shared00.fact51 fact1624 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1700 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1701 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1702 : ¬(Finite (sp24)) :=
  propLogic26 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1703 : Countable (sp24) :=
  propLogic28 _ _ _ Shared00.fact60 fact1633 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1704 : FirstCountableTopology (sp24) :=
  propLogic28 _ _ _ Shared00.fact69 fact1666 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1705 : SecondCountableTopology (sp24) :=
  propLogic28 _ _ _ Shared00.fact75 fact1671 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1706 : BaireSpace (OnePoint ℕ) :=
  propLogic45 _ _ Shared02.fact699 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1707 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic124 _ _ _ fact1706 Shared02.fact699 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1708 : BaireSpace (sp24) :=
  propLogic28 _ _ _ Shared00.fact49 fact1707 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1709 : T0Space (sp24) :=
  propLogic28 _ _ _ Shared00.fact81 fact1640 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1710 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact80 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1711 : ¬(T1Space (sp30)) :=
  propLogic26 _ _ _ Shared00.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1712 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact71 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1713 : ¬(T2Space (sp30)) :=
  propLogic26 _ _ _ Shared00.fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1714 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact62 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1715 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact84 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1716 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1717 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic26 _ _ _ Shared00.fact47 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1718 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic23 _ _ _ fact1688 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1719 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact48 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1720 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic23 _ _ _ fact1692 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1721 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic28 _ _ _ Shared00.fact58 fact1611 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1722 : CompactSpace (sp30) :=
  propLogic28 _ _ _ Shared00.fact53 fact1608 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1723 : LocallyCompactSpace (sp30) :=
  propLogic28 _ _ _ Shared00.fact72 fact1610 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1724 : ¬(PrespectralSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact54 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1725 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic28 _ _ _ Shared00.fact51 fact1623 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1726 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1727 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic26 _ _ _ Shared00.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1728 : ¬(Finite (sp30)) :=
  propLogic26 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1729 : Countable (sp30) :=
  propLogic28 _ _ _ Shared00.fact60 fact1632 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1730 : FirstCountableTopology (sp30) :=
  propLogic28 _ _ _ Shared00.fact69 fact1665 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1731 : SecondCountableTopology (sp30) :=
  propLogic28 _ _ _ Shared00.fact75 fact1670 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1732 : BaireSpace (sp30) :=
  propLogic28 _ _ _ Shared00.fact49 fact1706 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1733 : T0Space (sp30) :=
  propLogic28 _ _ _ Shared00.fact81 fact1639 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1734 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic22 _ _ _ fact1594 («conditional_rule.sum-t-d» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1735 : ¬(T1Space (sp3)) :=
  propLogic30 _ _ _ Shared02.fact827 («conditional_rule.sum-t1» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1736 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic30 _ _ _ Shared02.fact812 («conditional_rule.sum-kc-space» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1737 : ¬(T2Space (sp3)) :=
  propLogic30 _ _ _ Shared02.fact829 («conditional_rule.sum-t2» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1738 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic22 _ _ _ fact1600 («conditional_rule.sum-d-space» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1739 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic22 _ _ _ fact1601 («conditional_rule.sum-well-filtered» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1740 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic22 _ _ _ fact1602 («conditional_rule.sum-sober» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1741 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic22 _ _ _ fact1603 («conditional_rule.sum-alexandrov» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1742 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic22 _ _ _ fact1604 («conditional_rule.sum-scott» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1743 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic22 _ _ _ fact1605 («conditional_rule.sum-b-space» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1744 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic22 _ _ _ fact1606 («conditional_rule.sum-c-space» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1745 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic67 _ _ _ fact1614 Shared03.fact1077 («conditional_rule.sum-core-compact» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1746 : ¬(CompactSpace (sp3)) :=
  propLogic22 _ _ _ fact1617 («conditional_rule.sum-compact» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1747 : LocallyCompactSpace (sp3) :=
  propLogic67 _ _ _ fact1620 Shared03.fact1076 («conditional_rule.sum-locally-compact» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1748 : ¬(PrespectralSpace (sp3)) :=
  propLogic22 _ _ _ fact1622 («conditional_rule.sum-compact-open-basis» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1749 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact1068 («conditional_rule.sum-coherent» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1750 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic30 _ _ _ Shared02.fact239 («conditional_rule.sum-noetherian» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1751 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic30 _ _ _ Shared02.fact834 («conditional_rule.sum-zero-dimensional» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1752 : ¬(Finite (sp3)) :=
  propLogic30 _ _ _ Shared02.fact807 («conditional_rule.sum-finite» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1753 : Countable (sp3) :=
  propLogic67 _ _ _ fact1635 Shared03.fact1095 («conditional_rule.sum-countable» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1754 : ¬(FirstCountableTopology (sp3)) :=
  propLogic22 _ _ _ fact1636 («conditional_rule.sum-first-countable» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1755 : ¬(SecondCountableTopology (sp3)) :=
  propLogic22 _ _ _ fact1637 («conditional_rule.sum-second-countable» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1756 : ¬(BaireSpace (sp3)) :=
  propLogic22 _ _ _ fact1638 («conditional_rule.sum-baire» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1757 : T0Space (sp3) :=
  propLogic67 _ _ _ fact1642 Shared03.fact1104 («conditional_rule.sum-t0» (X := (sp17)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1758 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact167 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1759 : ¬(T1Space (sp0)) :=
  propLogic26 _ _ _ Shared03.fact177 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1760 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1761 : ¬(T2Space (sp0)) :=
  propLogic26 _ _ _ Shared03.fact178 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1762 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact130 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1763 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact182 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1764 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact165 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1765 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic26 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1766 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact154 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1767 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1768 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact84 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1769 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact117 fact1695 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1770 : ¬(CompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1771 : LocallyCompactSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact145 fact1697 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1772 : ¬(PrespectralSpace (sp0)) :=
  propLogic23 _ _ _ fact1698 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1773 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact94 fact1699 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1774 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact149 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1775 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1776 : ¬(Finite (sp0)) :=
  propLogic26 _ _ _ Shared03.fact133 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1777 : Countable (sp0) :=
  propLogic28 _ _ _ Shared03.fact125 fact1703 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1778 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared03.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1779 : ¬(SecondCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared03.fact159 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1780 : BaireSpace (sp0) :=
  propLogic28 _ _ _ Shared03.fact80 fact1708 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1781 : T0Space (sp0) :=
  propLogic28 _ _ _ Shared03.fact176 fact1709 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp24)))
private theorem fact1782 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact173 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1783 : ¬(T1Space (sp1)) :=
  propLogic26 _ _ _ Shared02.fact178 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1784 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1785 : ¬(T2Space (sp1)) :=
  propLogic26 _ _ _ Shared02.fact179 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1786 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact143 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1787 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact181 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1788 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact169 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1789 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ _ Shared02.fact105 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1790 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact162 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1791 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact108 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1792 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1793 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact133 fact1721 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1794 : CompactSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact123 fact1722 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1795 : LocallyCompactSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact156 fact1723 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1796 : ¬(PrespectralSpace (sp1)) :=
  propLogic23 _ _ _ fact1724 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1797 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact118 fact1725 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1798 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1799 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact182 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1800 : ¬(Finite (sp1)) :=
  propLogic26 _ _ _ Shared02.fact147 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1801 : Countable (sp1) :=
  propLogic28 _ _ _ Shared02.fact140 fact1729 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1802 : ¬(FirstCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared02.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1803 : ¬(SecondCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared02.fact165 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1804 : BaireSpace (sp1) :=
  propLogic28 _ _ _ Shared02.fact109 fact1732 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
private theorem fact1805 : T0Space (sp1) :=
  propLogic28 _ _ _ Shared02.fact177 fact1733 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp30)))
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
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact329, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact353, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact377, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact378, fact379, fact380, fact381, fact383, fact386, fact387, fact388, fact391, fact393, fact395, fact397, fact399, fact401, fact403, fact405, fact407, fact408, fact409, fact411, fact413, fact415, fact417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact383) (dec_true fact386) (dec_true fact387) (dec_false fact388) (dec_false fact391) (dec_false fact393) (dec_false fact395) (dec_false fact397) (dec_true fact399) (dec_false fact401) (dec_false fact403) (dec_false fact405) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact411) (dec_false fact413) (dec_false fact415) (dec_false fact417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact419, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact420, fact421, fact422, fact423, fact382, fact385, fact384, fact424, fact390, fact392, fact394, fact396, fact398, fact400, fact402, fact404, fact406, fact425, fact426, fact410, fact412, fact414, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact382) (dec_true fact385) (dec_true fact384) (dec_false fact424) (dec_false fact390) (dec_false fact392) (dec_false fact394) (dec_false fact396) (dec_true fact398) (dec_false fact400) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_false fact425) (dec_false fact426) (dec_true fact410) (dec_false fact412) (dec_false fact414) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact418, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact450, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact169, fact171, fact173, fact175, fact177, fact179, fact181, fact451, fact452, fact453, fact454, fact187, fact455, fact190, fact456, fact193, fact457, fact458, fact459, fact460, fact199, fact201, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact169) (dec_true fact171) (dec_false fact173) (dec_false fact175) (dec_true fact177) (dec_true fact179) (dec_false fact181) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact187) (dec_false fact455) (dec_false fact190) (dec_false fact456) (dec_true fact193) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact199) (dec_false fact201) (dec_false fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact205, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact469, fact471, fact474, fact475, fact479, fact480, fact481, fact483, fact484, fact488, fact489, fact493, fact494, fact495, fact496, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_true fact466) (dec_true fact467) (dec_false fact469) (dec_false fact471) (dec_false fact474) (dec_false fact475) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact483) (dec_true fact484) (dec_false fact488) (dec_false fact489) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact498, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact499) (dec_true fact500) (dec_true fact501) (dec_false fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact522, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact546, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact548, fact550, fact551, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact568, fact569, fact571, fact573, fact575, fact577, fact578, fact580, fact582, fact584, fact586, fact588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact548) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact554) (dec_false fact556) (dec_false fact558) (dec_false fact560) (dec_false fact562) (dec_false fact564) (dec_false fact566) (dec_false fact568) (dec_true fact569) (dec_false fact571) (dec_false fact573) (dec_true fact575) (dec_false fact577) (dec_false fact578) (dec_false fact580) (dec_true fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact590, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact547, fact591, fact592, fact593, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact594, fact570, fact572, fact574, fact576, fact595, fact579, fact581, fact583, fact585, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact547) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_true fact553) (dec_false fact555) (dec_false fact557) (dec_false fact559) (dec_false fact561) (dec_false fact563) (dec_false fact565) (dec_false fact567) (dec_true fact594) (dec_false fact570) (dec_false fact572) (dec_true fact574) (dec_false fact576) (dec_false fact595) (dec_false fact579) (dec_true fact581) (dec_false fact583) (dec_false fact585) (dec_false fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact589, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_true fact600) (dec_true fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact619, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact624) (dec_true fact625) (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact643, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_true fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact667, realises191⟩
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
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact677, fact679, fact681, fact683, fact685, fact687, fact689, fact691, fact693, fact695, fact696, fact697, fact699, fact701, fact703, fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact677) (dec_true fact679) (dec_false fact681) (dec_false fact683) (dec_true fact685) (dec_true fact687) (dec_true fact689) (dec_true fact691) (dec_true fact693) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact699) (dec_true fact701) (dec_false fact703) (dec_false fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact706, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact707, fact708, fact709, fact710, fact712, fact714, fact716, fact717, fact719, fact721, fact723, fact725, fact727, fact729, fact731, fact733, fact735, fact736, fact737, fact739, fact741, fact743, fact745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact717) (dec_true fact719) (dec_true fact721) (dec_true fact723) (dec_true fact725) (dec_true fact727) (dec_true fact729) (dec_true fact731) (dec_true fact733) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact739) (dec_true fact741) (dec_false fact743) (dec_false fact745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact747, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact748, fact749, fact750, fact751, fact711, fact713, fact715, fact752, fact718, fact720, fact722, fact724, fact726, fact728, fact730, fact732, fact734, fact753, fact754, fact738, fact740, fact742, fact744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact711) (dec_false fact713) (dec_false fact715) (dec_true fact752) (dec_true fact718) (dec_true fact720) (dec_true fact722) (dec_true fact724) (dec_true fact726) (dec_true fact728) (dec_true fact730) (dec_true fact732) (dec_true fact734) (dec_false fact753) (dec_false fact754) (dec_false fact738) (dec_true fact740) (dec_false fact742) (dec_false fact744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact746, realises321⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact778, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact780, fact783, fact784, fact785, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact795, fact797, fact799, fact801, fact803, fact805, fact806, fact807, fact808, fact809, fact810, fact812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact780) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact795) (dec_true fact797) (dec_false fact799) (dec_false fact801) (dec_false fact803) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact814, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact816, fact818, fact819, fact820, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact830, fact832, fact834, fact836, fact838, fact840, fact841, fact842, fact843, fact844, fact845, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact816) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact830) (dec_true fact832) (dec_false fact834) (dec_false fact836) (dec_false fact838) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact849, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact850, fact851, fact853, fact855, fact856, fact859, fact860, fact862, fact864, fact866, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact876, fact878, fact880, fact882, fact884, fact885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact850) (dec_false fact851) (dec_false fact853) (dec_false fact855) (dec_true fact856) (dec_true fact859) (dec_true fact860) (dec_false fact862) (dec_false fact864) (dec_false fact866) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact876) (dec_false fact878) (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_true fact885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact886, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact815, fact817, fact852, fact854, fact821, fact858, fact857, fact861, fact863, fact865, fact867, fact829, fact831, fact833, fact835, fact837, fact839, fact875, fact877, fact879, fact881, fact883, fact846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact815) (dec_true fact817) (dec_false fact852) (dec_false fact854) (dec_true fact821) (dec_true fact858) (dec_true fact857) (dec_false fact861) (dec_false fact863) (dec_false fact865) (dec_false fact867) (dec_false fact829) (dec_true fact831) (dec_false fact833) (dec_false fact835) (dec_false fact837) (dec_false fact839) (dec_false fact875) (dec_false fact877) (dec_false fact879) (dec_false fact881) (dec_false fact883) (dec_true fact846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact848, realises522⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_true fact892) (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact910, realises589⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact921, fact922, fact924, fact931, fact933, fact937, fact939, fact942, fact944, fact950, fact951, fact955, fact956, fact957, fact959, fact961, fact966, fact969, fact971, fact972, fact973, fact974, fact976⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact921) (dec_true fact922) (dec_true fact924) (dec_false fact931) (dec_true fact933) (dec_true fact937) (dec_true fact939) (dec_false fact942) (dec_false fact944) (dec_false fact950) (dec_false fact951) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact959) (dec_true fact961) (dec_false fact966) (dec_false fact969) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact976)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact978, realises590⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1002, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1026, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_true fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1050, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_true fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1074, realises604⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1075) (dec_true fact1076) (dec_true fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1099, realises605⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1123, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1124, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1124) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1148, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1149, fact1150, fact1151, fact1152, fact1153, fact1156, fact1157, fact1158, fact1160, fact1162, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1174, fact1176, fact1178, fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_true fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1160) (dec_false fact1162) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1174) (dec_false fact1176) (dec_false fact1178) (dec_true fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1180, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact779, fact782, fact1181, fact1182, fact786, fact1155, fact1154, fact1183, fact1159, fact1161, fact1163, fact794, fact796, fact798, fact800, fact802, fact804, fact1184, fact1185, fact1173, fact1175, fact1177, fact811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact779) (dec_false fact782) (dec_false fact1181) (dec_false fact1182) (dec_true fact786) (dec_true fact1155) (dec_true fact1154) (dec_false fact1183) (dec_false fact1159) (dec_false fact1161) (dec_false fact1163) (dec_false fact794) (dec_true fact796) (dec_false fact798) (dec_false fact800) (dec_false fact802) (dec_false fact804) (dec_false fact1184) (dec_false fact1185) (dec_true fact1173) (dec_false fact1175) (dec_false fact1177) (dec_true fact811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact813, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1209, realises692⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1210) (dec_true fact1211) (dec_true fact1212) (dec_false fact1213) (dec_true fact1214) (dec_true fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1233, realises712⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1257, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1281, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1305, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared00.fact395, Shared00.fact389, Shared00.fact392, Shared00.fact397, Shared00.fact390, Shared00.fact398, Shared00.fact394, fact468, fact470, fact473, fact472, fact478, Shared00.fact386, fact477, fact482, Shared00.fact385, fact487, Shared00.fact399, fact492, Shared00.fact388, Shared00.fact391, Shared00.fact393, Shared00.fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared00.fact395) (dec_true Shared00.fact389) (dec_false Shared00.fact392) (dec_false Shared00.fact397) (dec_true Shared00.fact390) (dec_true Shared00.fact398) (dec_true Shared00.fact394) (dec_false fact468) (dec_false fact470) (dec_false fact473) (dec_false fact472) (dec_false fact478) (dec_true Shared00.fact386) (dec_false fact477) (dec_false fact482) (dec_true Shared00.fact385) (dec_false fact487) (dec_false Shared00.fact399) (dec_false fact492) (dec_true Shared00.fact388) (dec_false Shared00.fact391) (dec_false Shared00.fact393) (dec_true Shared00.fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared00.fact396, realises724⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact920, fact919, fact923, fact930, fact932, fact936, fact938, fact941, fact943, fact949, fact948, fact954, fact1087, fact953, fact958, fact960, fact965, fact968, fact970, fact945, fact940, fact947, fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact920) (dec_true fact919) (dec_true fact923) (dec_false fact930) (dec_true fact932) (dec_true fact936) (dec_true fact938) (dec_false fact941) (dec_false fact943) (dec_false fact949) (dec_false fact948) (dec_false fact954) (dec_true fact1087) (dec_false fact953) (dec_false fact958) (dec_true fact960) (dec_false fact965) (dec_false fact968) (dec_false fact970) (dec_true fact945) (dec_false fact940) (dec_false fact947) (dec_true fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact977, realises725⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1307, fact1309, fact1311, fact1313, fact1315, fact1317, fact1319, fact1321, fact1323, fact1325, fact1326, fact1328, fact1330, fact1332, fact1334, fact1336, fact1338, fact1340, fact1342, fact1344, fact1346, fact1348, fact1350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1307) (dec_false fact1309) (dec_false fact1311) (dec_false fact1313) (dec_false fact1315) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_true fact1323) (dec_false fact1325) (dec_false fact1326) (dec_true fact1328) (dec_true fact1330) (dec_true fact1332) (dec_false fact1334) (dec_false fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1342) (dec_false fact1344) (dec_true fact1346) (dec_false fact1348) (dec_true fact1350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1352, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1306, fact1308, fact1310, fact1312, fact1314, fact1316, fact1318, fact1320, fact1322, fact1324, fact1353, fact1327, fact1329, fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1347, fact1349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1306) (dec_false fact1308) (dec_false fact1310) (dec_false fact1312) (dec_false fact1314) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_true fact1322) (dec_false fact1324) (dec_true fact1353) (dec_true fact1327) (dec_true fact1329) (dec_true fact1331) (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_false fact1343) (dec_true fact1345) (dec_false fact1347) (dec_true fact1349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1351, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1359, fact1361, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1359) (dec_false fact1361) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1381, realises802⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_true fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1405, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_false fact1427) (dec_true fact1428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1429, realises808⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1430, fact1432, fact1434, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1451, fact1453, fact1454, fact1455, fact1456, fact1457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1430) (dec_false fact1432) (dec_false fact1434) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_true fact1445) (dec_true fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1451) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_true fact1457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1458, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472) (dec_false fact1473) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_true fact1481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1482, realises847⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1486, fact1491, fact1497, fact1495, fact1498, fact1502, fact1501, fact1485, fact1503, fact1499, fact1500, fact1505, fact1508, fact1504, fact1509, fact1510, fact1511, fact1516, fact1493, fact1489, fact1492, fact1517, fact1518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1486) (dec_false fact1491) (dec_false fact1497) (dec_false fact1495) (dec_true fact1498) (dec_true fact1502) (dec_true fact1501) (dec_true fact1485) (dec_true fact1503) (dec_true fact1499) (dec_true fact1500) (dec_true fact1505) (dec_false fact1508) (dec_true fact1504) (dec_true fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1516) (dec_false fact1493) (dec_false fact1489) (dec_true fact1492) (dec_false fact1517) (dec_true fact1518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1484, realises862⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_true fact1528) (dec_true fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1542, realises873⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact668, fact1431, fact1433, fact1435, fact1358, fact1360, fact1362, fact676, fact678, fact680, fact682, fact684, fact686, fact688, fact690, fact692, fact694, fact1450, fact1452, fact698, fact700, fact702, fact1379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact668) (dec_false fact1431) (dec_false fact1433) (dec_false fact1435) (dec_false fact1358) (dec_false fact1360) (dec_false fact1362) (dec_false fact676) (dec_true fact678) (dec_false fact680) (dec_false fact682) (dec_true fact684) (dec_true fact686) (dec_true fact688) (dec_true fact690) (dec_true fact692) (dec_true fact694) (dec_false fact1450) (dec_false fact1452) (dec_false fact698) (dec_true fact700) (dec_false fact702) (dec_true fact1379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact705, realises879⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_true fact1565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1566, realises882⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1567, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1567) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1592, realises971⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1594, fact1596, fact1597, fact1598, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1614, fact1617, fact1620, fact1622, fact1626, fact1629, fact1630, fact1631, fact1635, fact1636, fact1637, fact1638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false fact1594) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_true fact1614) (dec_false fact1617) (dec_true fact1620) (dec_false fact1622) (dec_true fact1626) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1642, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1668, fact1673, fact1674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_true fact1656) (dec_false fact1657) (dec_true fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_true fact1668) (dec_true fact1673) (dec_false fact1674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1675, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1690, fact1691, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1690) (dec_false fact1691) (dec_false fact1694) (dec_true fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1709, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723) (dec_false fact1724) (dec_true fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_true fact1730) (dec_true fact1731) (dec_true fact1732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1733, realises1132⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_true fact1745) (dec_false fact1746) (dec_true fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_true fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1757, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_true fact1769) (dec_false fact1770) (dec_true fact1771) (dec_false fact1772) (dec_true fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_true fact1777) (dec_false fact1778) (dec_false fact1779) (dec_true fact1780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1781, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_true fact1793) (dec_true fact1794) (dec_true fact1795) (dec_false fact1796) (dec_true fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_true fact1801) (dec_false fact1802) (dec_false fact1803) (dec_true fact1804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1805, realises1147⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
