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
private noncomputable abbrev sp22 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := (ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp24 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp26 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp27 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp28 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp33 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp34 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp37 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp40 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp41 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp42 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp43 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp45 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp49 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp50 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp51 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp52 := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp53 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp55 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp56 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp58 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp59 := (OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp60 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp61 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp63 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp64 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp67 := OnePoint TopologyByExample.SequentialFan
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp69 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp70 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp71 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact406 Shared00.fact1223 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact1 : ¬(T1Space (sp37)) :=
  propLogic38 _ _ _ Shared00.fact1226 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic38 _ _ _ Shared00.fact1215 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic106 _ _ _ Shared03.fact391 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
private theorem fact4 : ¬(T2Space (sp37)) :=
  propLogic40 _ _ _ fact3 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic38 _ _ _ Shared00.fact1208 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic38 _ _ _ Shared00.fact1229 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic38 _ _ _ Shared00.fact1222 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic1 _ _ Shared03.fact404 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic40 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic9 _ _ _ Shared03.fact406 fact8 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic40 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
private theorem fact13 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic7 _ _ _ fact12 Shared03.fact405 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
private theorem fact14 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic40 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic40 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact18 : CompactSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact395 Shared00.fact1198 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(PrespectralSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic38 _ _ _ Shared00.fact1196 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact22 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic14 _ _ Shared00.fact1257 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℚ)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic104 _ _ _ _ Shared03.fact401 Shared03.fact391 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
private theorem fact25 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic40 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(Finite (OnePoint ℚ)) :=
  propLogic15 _ _ Shared00.fact1256 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
private theorem fact28 : ¬(Finite (sp37)) :=
  propLogic40 _ _ _ fact27 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(Countable (sp37)) :=
  propLogic38 _ _ _ Shared00.fact1207 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(FirstCountableTopology (sp37)) :=
  propLogic40 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(SecondCountableTopology (sp37)) :=
  propLogic40 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(BaireSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : T0Space (sp37) :=
  propLogic54 _ _ _ Shared03.fact408 Shared00.fact1225 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : TopologyByExample.TDSpace (sp35) :=
  propLogic33 _ _ _ Shared03.fact406 Shared02.fact670 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact35 : ¬(T1Space (sp35)) :=
  propLogic31 _ _ _ Shared02.fact672 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact37 : ¬(T2Space (sp35)) :=
  propLogic28 _ _ _ fact3 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact38 : TopologyByExample.DSpace (sp35) :=
  propLogic33 _ _ _ Shared03.fact403 Shared02.fact664 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact39 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact675 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact40 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact669 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact41 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic28 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact42 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic28 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact43 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic28 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact44 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic28 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact45 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : CompactSpace (sp35) :=
  propLogic33 _ _ _ Shared03.fact395 Shared02.fact657 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : ¬(PrespectralSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact49 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact656 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact50 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic28 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic28 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact52 : ¬(Finite (sp35)) :=
  propLogic28 _ _ _ fact27 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact53 : ¬(Countable (sp35)) :=
  propLogic31 _ _ _ Shared02.fact663 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact54 : ¬(FirstCountableTopology (sp35)) :=
  propLogic28 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact55 : ¬(SecondCountableTopology (sp35)) :=
  propLogic28 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact56 : ¬(BaireSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact57 : T0Space (sp35) :=
  propLogic33 _ _ _ Shared03.fact408 Shared02.fact671 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact58 : TopologyByExample.TDSpace (sp38) :=
  propLogic33 _ _ _ Shared03.fact406 Shared03.fact1185 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact59 : T1Space (sp38) :=
  propLogic33 _ _ _ Shared03.fact402 Shared02.fact651 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact647 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact61 : ¬(T2Space (sp38)) :=
  propLogic28 _ _ _ fact3 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact62 : TopologyByExample.DSpace (sp38) :=
  propLogic33 _ _ _ Shared03.fact403 Shared03.fact1167 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic31 _ _ _ Shared03.fact1191 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic31 _ _ _ Shared03.fact1182 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic28 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact66 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic28 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic28 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic28 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic28 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : CompactSpace (sp38) :=
  propLogic33 _ _ _ Shared03.fact395 Shared02.fact643 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic28 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(PrespectralSpace (sp38)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic31 _ _ _ Shared03.fact1149 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic28 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic28 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : ¬(Finite (sp38)) :=
  propLogic28 _ _ _ fact27 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : ¬(Countable (sp38)) :=
  propLogic31 _ _ _ Shared02.fact645 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(FirstCountableTopology (sp38)) :=
  propLogic28 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : ¬(SecondCountableTopology (sp38)) :=
  propLogic28 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(BaireSpace (sp38)) :=
  propLogic28 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : T0Space (sp38) :=
  propLogic33 _ _ _ Shared03.fact408 Shared03.fact1189 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic28 _ _ _ Shared03.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact83 : ¬(T1Space (sp24)) :=
  propLogic28 _ _ _ Shared03.fact836 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact741 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact85 : ¬(T2Space (sp24)) :=
  propLogic31 _ _ _ Shared02.fact753 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact86 : TopologyByExample.DSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact825 Shared02.fact737 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact87 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact814 Shared02.fact755 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact88 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared03.fact390 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact89 : TopologyByExample.SoberSpace (sp56) :=
  propLogic8 _ _ _ fact88 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact90 : TopologyByExample.SoberSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact813 fact89 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact91 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic31 _ _ _ Shared02.fact708 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact744 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact93 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact709 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact94 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact722 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact95 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact732 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact96 : CompactSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact872 Shared02.fact725 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact97 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact742 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact98 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact723 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact100 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact743 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact101 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact756 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact102 : ¬(Finite (sp24)) :=
  propLogic31 _ _ _ Shared02.fact738 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact103 : ¬(Countable (sp24)) :=
  propLogic31 _ _ _ Shared02.fact733 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact104 : ¬(FirstCountableTopology (sp24)) :=
  propLogic31 _ _ _ Shared02.fact740 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact105 : ¬(SecondCountableTopology (sp24)) :=
  propLogic31 _ _ _ Shared02.fact746 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact106 : ¬(BaireSpace (sp24)) :=
  propLogic31 _ _ _ Shared02.fact721 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact107 : T0Space (sp24) :=
  propLogic33 _ _ _ Shared03.fact824 Shared02.fact751 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact108 : TopologyByExample.TDSpace (sp30) :=
  propLogic34 _ _ Shared02.fact748 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty (OnePoint ℚ) := by
  have h219 : Nonempty (OnePoint ℚ) := inferInstance
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition110 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h221 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nonempty (sp56) := by
  have h220 : Nonempty (OnePoint ℚ) := condition109
  let : Nonempty (OnePoint ℚ) := h220
  have h222 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h222
  have h218 : Nonempty (sp56) := inferInstance
  exact h218
private theorem fact112 : ¬(T1Space (sp30)) :=
  have _h223 : Nonempty (sp56) := condition111
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact113 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h226 : Nonempty (sp56) := condition111
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact114 : ¬(T2Space (sp30)) :=
  have _h229 : Nonempty (sp56) := condition111
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact115 : TopologyByExample.DSpace (sp30) :=
  propLogic34 _ _ Shared02.fact737 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact116 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic34 _ _ Shared02.fact755 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact117 : TopologyByExample.SoberSpace (sp30) :=
  propLogic34 _ _ fact89 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact118 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic32 _ _ Shared02.fact708 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact119 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic32 _ _ Shared02.fact744 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact120 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact709 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact121 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact722 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact122 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact732 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact123 : CompactSpace (sp30) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact124 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact742 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact125 : ¬(PrespectralSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact728 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact126 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact723 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact127 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact743 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact128 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h258 : Nonempty (sp56) := condition111
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact129 : ¬(Finite (sp30)) :=
  propLogic32 _ _ Shared02.fact738 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact130 : ¬(Countable (sp30)) :=
  propLogic32 _ _ Shared02.fact733 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact131 : ¬(FirstCountableTopology (sp30)) :=
  propLogic32 _ _ Shared02.fact740 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact132 : ¬(SecondCountableTopology (sp30)) :=
  propLogic32 _ _ Shared02.fact746 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact133 : ¬(BaireSpace (sp30)) :=
  propLogic32 _ _ Shared02.fact721 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact134 : T0Space (sp30) :=
  propLogic34 _ _ Shared02.fact751 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact135 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic31 _ _ _ Shared03.fact749 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact136 : ¬(T2Space (sp23)) :=
  propLogic31 _ _ _ Shared03.fact758 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic31 _ _ _ Shared03.fact759 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact138 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic31 _ _ _ Shared03.fact754 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1135 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1178 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1147 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : ¬(CompactSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact144 : LocallyCompactSpace (sp23) :=
  propLogic33 _ _ _ Shared01.fact659 Shared03.fact750 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : ¬(PrespectralSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact146 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic31 _ _ _ Shared03.fact742 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic28 _ _ _ Shared01.fact672 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact149 : ¬(Finite (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1170 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact150 : ¬(Countable (sp23)) :=
  propLogic28 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact151 : ¬(FirstCountableTopology (sp23)) :=
  propLogic31 _ _ _ Shared03.fact748 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact152 : ¬(SecondCountableTopology (sp23)) :=
  propLogic31 _ _ _ Shared03.fact753 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact153 : ¬(BaireSpace (sp23)) :=
  propLogic31 _ _ _ Shared03.fact740 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact154 : TopologyByExample.TDSpace (sp19) :=
  propLogic53 _ _ _ Shared03.fact378 Shared03.fact522 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : TopologyByExample.TDSpace (sp13) :=
  propLogic33 _ _ _ Shared03.fact1184 fact154 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact156 : T1Space (sp19) :=
  propLogic53 _ _ _ Shared03.fact368 Shared03.fact460 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : T1Space (sp13) :=
  propLogic33 _ _ _ Shared01.fact670 fact156 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact158 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic30 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic31 _ _ _ fact158 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact160 : ¬(T2Space (sp19)) :=
  propLogic35 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(T2Space (sp13)) :=
  propLogic31 _ _ _ fact160 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact162 : TopologyByExample.DSpace (sp19) :=
  propLogic53 _ _ _ Shared03.fact369 Shared03.fact497 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : TopologyByExample.DSpace (sp13) :=
  propLogic33 _ _ _ Shared03.fact1166 fact162 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact164 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic53 _ _ _ Shared03.fact382 Shared03.fact493 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic33 _ _ _ Shared01.fact671 fact164 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact519 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ _ fact166 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact168 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1135 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact169 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1178 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact170 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact171 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1147 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact172 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact494 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact173 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic31 _ _ _ fact172 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact174 : ¬(CompactSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact175 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact465 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact176 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic31 _ _ _ fact175 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact177 : ¬(PrespectralSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact178 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic53 _ _ _ Shared03.fact358 Shared03.fact483 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact179 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic33 _ _ _ Shared01.fact644 fact178 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic28 _ _ _ Shared01.fact672 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact182 : ¬(Finite (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1170 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact183 : ¬(Countable (sp13)) :=
  propLogic28 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact184 : ¬(FirstCountableTopology (sp19)) :=
  propLogic35 _ _ _ Shared03.fact503 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact185 : ¬(FirstCountableTopology (sp13)) :=
  propLogic31 _ _ _ fact184 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact186 : ¬(SecondCountableTopology (sp19)) :=
  propLogic35 _ _ _ Shared03.fact525 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact187 : ¬(SecondCountableTopology (sp13)) :=
  propLogic31 _ _ _ fact186 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact188 : ¬(BaireSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact478 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact189 : ¬(BaireSpace (sp13)) :=
  propLogic31 _ _ _ fact188 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact190 : T0Space (sp19) :=
  propLogic53 _ _ _ Shared03.fact380 Shared03.fact518 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact191 : T0Space (sp13) :=
  propLogic33 _ _ _ Shared03.fact1188 fact190 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp19)))
private theorem fact192 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact1184 Shared03.fact406 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact193 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact670 Shared03.fact402 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact194 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ Shared03.fact390 Shared01.fact501 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact195 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact643 fact194 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact196 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact3 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact197 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact1166 Shared03.fact403 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact198 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact671 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact199 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact666 fact88 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact200 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact201 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact10 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact202 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact203 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact204 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact205 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic40 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact206 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact207 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact208 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic103 _ _ _ _ _ _ _ _ _ _ Shared03.fact390 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact209 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared01.fact644 fact208 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact210 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact211 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact212 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact213 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic40 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact214 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact215 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact216 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact217 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact1188 Shared03.fact408 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact218 : TopologyByExample.TDSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact406 Shared02.fact219 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact219 : ¬(T1Space (sp48)) :=
  propLogic35 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact220 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact594 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact221 : ¬(T2Space (sp48)) :=
  propLogic35 _ _ _ Shared03.fact606 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact222 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact585 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact223 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact224 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact600 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact225 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic30 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact226 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact587 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact227 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic30 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact228 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic30 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact229 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact230 : CompactSpace (sp48) :=
  propLogic53 _ _ _ Shared03.fact395 Shared03.fact575 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact231 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact232 : ¬(PrespectralSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact233 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic53 _ _ _ fact208 Shared02.fact198 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact234 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic30 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact614 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact236 : ¬(Finite (sp48)) :=
  propLogic35 _ _ _ Shared03.fact588 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact237 : ¬(Countable (sp48)) :=
  propLogic35 _ _ _ Shared03.fact583 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact238 : ¬(FirstCountableTopology (sp48)) :=
  propLogic30 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact239 : ¬(SecondCountableTopology (sp48)) :=
  propLogic35 _ _ _ Shared03.fact598 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact240 : ¬(BaireSpace (sp48)) :=
  propLogic30 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact241 : T0Space (sp48) :=
  propLogic53 _ _ _ Shared03.fact408 Shared03.fact592 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact242 : TopologyByExample.TDSpace (sp71) :=
  propLogic54 _ _ _ Shared03.fact406 Shared03.fact679 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact243 : T1Space (sp71) :=
  propLogic54 _ _ _ Shared03.fact402 Shared03.fact646 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact244 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact676 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact245 : ¬(T2Space (sp71)) :=
  propLogic38 _ _ _ Shared03.fact690 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact246 : TopologyByExample.DSpace (sp71) :=
  propLogic54 _ _ _ Shared03.fact403 Shared03.fact647 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact247 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact248 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact649 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact249 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic38 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact250 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact680 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact251 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact252 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact253 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic40 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact254 : CompactSpace (sp71) :=
  propLogic54 _ _ _ Shared03.fact395 Shared03.fact659 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact255 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic40 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact256 : ¬(PrespectralSpace (sp71)) :=
  propLogic40 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact257 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic54 _ _ _ fact208 Shared00.fact400 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact258 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact259 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact694 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact260 : ¬(Finite (sp71)) :=
  propLogic38 _ _ _ Shared03.fact673 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact261 : ¬(Countable (sp71)) :=
  propLogic38 _ _ _ Shared03.fact669 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact262 : ¬(FirstCountableTopology (sp71)) :=
  propLogic38 _ _ _ Shared03.fact642 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact263 : ¬(SecondCountableTopology (sp71)) :=
  propLogic38 _ _ _ Shared03.fact672 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact264 : ¬(BaireSpace (sp71)) :=
  propLogic40 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact265 : T0Space (sp71) :=
  propLogic54 _ _ _ Shared03.fact408 Shared03.fact686 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact266 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact267 : ¬(T1Space (sp62)) :=
  propLogic40 _ _ _ Shared03.fact836 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact268 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact828 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact269 : ¬(T2Space (sp62)) :=
  propLogic38 _ _ _ fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact270 : TopologyByExample.DSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact825 Shared03.fact403 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact271 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact814 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact272 : TopologyByExample.SoberSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact813 fact88 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact273 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic38 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact274 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic38 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact275 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic38 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact276 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic38 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact277 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact278 : CompactSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact872 Shared03.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact279 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact280 : ¬(PrespectralSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact281 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact871 fact208 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact282 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic38 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact283 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic38 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact284 : ¬(Finite (sp62)) :=
  propLogic38 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact285 : ¬(Countable (sp62)) :=
  propLogic40 _ _ _ Shared03.fact820 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact286 : ¬(FirstCountableTopology (sp62)) :=
  propLogic38 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact287 : ¬(SecondCountableTopology (sp62)) :=
  propLogic38 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact288 : ¬(BaireSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact289 : T0Space (sp62) :=
  propLogic54 _ _ _ Shared03.fact824 Shared03.fact408 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact290 : TopologyByExample.TDSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact1184 Shared02.fact493 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact291 : ¬(T1Space (sp28)) :=
  propLogic38 _ _ _ Shared02.fact496 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact292 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact483 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact293 : ¬(T2Space (sp28)) :=
  propLogic38 _ _ _ Shared02.fact497 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact294 : TopologyByExample.DSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact1166 Shared02.fact478 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact295 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact498 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact296 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact491 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact297 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic38 _ _ _ Shared02.fact459 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact298 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact486 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact299 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact462 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact300 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact465 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact301 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared02.fact473 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact302 : ¬(CompactSpace (sp28)) :=
  propLogic40 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact303 : LocallyCompactSpace (sp28) :=
  propLogic54 _ _ _ Shared01.fact659 Shared02.fact484 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact304 : ¬(PrespectralSpace (sp28)) :=
  propLogic40 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact305 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic54 _ _ _ Shared01.fact644 Shared02.fact468 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic40 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact499 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact308 : ¬(Finite (sp28)) :=
  propLogic38 _ _ _ Shared02.fact480 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact309 : ¬(Countable (sp28)) :=
  propLogic40 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact310 : ¬(FirstCountableTopology (sp28)) :=
  propLogic38 _ _ _ Shared02.fact481 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact311 : ¬(SecondCountableTopology (sp28)) :=
  propLogic38 _ _ _ Shared02.fact488 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact312 : ¬(BaireSpace (sp28)) :=
  propLogic38 _ _ _ Shared02.fact464 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact313 : T0Space (sp28) :=
  propLogic54 _ _ _ Shared03.fact1188 Shared02.fact495 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact314 : TopologyByExample.TDSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact1184 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact315 : T1Space (sp55) :=
  propLogic54 _ _ _ Shared01.fact670 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact316 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact317 : ¬(T2Space (sp55)) :=
  propLogic38 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact318 : TopologyByExample.DSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact1166 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact319 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact320 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact321 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic38 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact322 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact323 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact324 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact325 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact326 : ¬(CompactSpace (sp55)) :=
  propLogic40 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact327 : LocallyCompactSpace (sp55) :=
  propLogic54 _ _ _ Shared01.fact659 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact328 : ¬(PrespectralSpace (sp55)) :=
  propLogic40 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact329 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic54 _ _ _ Shared01.fact644 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact330 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic40 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact331 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact332 : ¬(Finite (sp55)) :=
  propLogic38 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact333 : ¬(Countable (sp55)) :=
  propLogic40 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact334 : ¬(FirstCountableTopology (sp55)) :=
  propLogic38 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact335 : ¬(SecondCountableTopology (sp55)) :=
  propLogic38 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact336 : ¬(BaireSpace (sp55)) :=
  propLogic38 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact337 : T0Space (sp55) :=
  propLogic54 _ _ _ Shared03.fact1188 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact338 : TopologyByExample.TDSpace (sp29) :=
  propLogic34 _ _ fact314 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty ℝ := by
  have h683 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition340 : Nonempty (ℝ × ℝ) := by
  have h684 : Nonempty ℝ := condition339
  let : Nonempty ℝ := h684
  have h685 : Nonempty ℝ := condition339
  let : Nonempty ℝ := h685
  have h682 : Nonempty (ℝ × ℝ) := inferInstance
  exact h682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition341 : Nonempty (sp55) := by
  have h686 : Nonempty (ℝ × ℝ) := condition340
  let : Nonempty (ℝ × ℝ) := h686
  have h681 : Nonempty (sp55) := inferInstance
  exact h681
private theorem fact342 : ¬(T1Space (sp29)) :=
  have _h687 : Nonempty (sp55) := condition341
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact343 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h690 : Nonempty (sp55) := condition341
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact344 : ¬(T2Space (sp29)) :=
  have _h693 : Nonempty (sp55) := condition341
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact345 : TopologyByExample.DSpace (sp29) :=
  propLogic34 _ _ fact318 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact346 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic32 _ _ fact319 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact347 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic32 _ _ fact320 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact348 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic32 _ _ fact321 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact349 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic32 _ _ fact322 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact350 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic32 _ _ fact323 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact351 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic32 _ _ fact324 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact352 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic34 _ _ fact325 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact353 : CompactSpace (sp29) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact354 : LocallyCompactSpace (sp29) :=
  propLogic34 _ _ fact327 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact355 : ¬(PrespectralSpace (sp29)) :=
  propLogic32 _ _ fact328 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact356 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic34 _ _ fact329 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact357 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic32 _ _ fact330 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h722 : Nonempty (sp55) := condition341
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact359 : ¬(Finite (sp29)) :=
  propLogic32 _ _ fact332 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact360 : ¬(Countable (sp29)) :=
  propLogic32 _ _ fact333 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact361 : ¬(FirstCountableTopology (sp29)) :=
  propLogic32 _ _ fact334 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact362 : ¬(SecondCountableTopology (sp29)) :=
  propLogic32 _ _ fact335 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact363 : ¬(BaireSpace (sp29)) :=
  propLogic32 _ _ fact336 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact364 : T0Space (sp29) :=
  propLogic34 _ _ fact337 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact365 : TopologyByExample.TDSpace (sp31) :=
  propLogic54 _ _ _ Shared03.fact406 Shared01.fact1109 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(T1Space (sp31)) :=
  propLogic38 _ _ _ Shared01.fact1113 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic38 _ _ _ Shared01.fact1100 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(T2Space (sp31)) :=
  propLogic40 _ _ _ fact3 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic38 _ _ _ Shared01.fact1095 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic38 _ _ _ Shared01.fact1116 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic38 _ _ _ Shared01.fact1108 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic40 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic40 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic40 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic40 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic40 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : CompactSpace (sp31) :=
  propLogic54 _ _ _ Shared03.fact395 Shared01.fact1085 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic40 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(PrespectralSpace (sp31)) :=
  propLogic40 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic38 _ _ _ Shared01.fact1083 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic40 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(Finite (sp31)) :=
  propLogic40 _ _ _ fact27 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : Countable (sp31) :=
  propLogic54 _ _ _ fact12 Shared01.fact1094 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(FirstCountableTopology (sp31)) :=
  propLogic40 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(SecondCountableTopology (sp31)) :=
  propLogic40 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(BaireSpace (sp31)) :=
  propLogic40 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : T0Space (sp31) :=
  propLogic54 _ _ _ Shared03.fact408 Shared01.fact1111 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : TopologyByExample.TDSpace (sp34) :=
  propLogic33 _ _ _ Shared03.fact406 Shared01.fact887 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact390 : ¬(T1Space (sp34)) :=
  propLogic31 _ _ _ Shared01.fact890 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact391 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic31 _ _ _ Shared01.fact880 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact392 : ¬(T2Space (sp34)) :=
  propLogic28 _ _ _ fact3 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact393 : TopologyByExample.DSpace (sp34) :=
  propLogic33 _ _ _ Shared03.fact403 Shared01.fact877 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact394 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic31 _ _ _ Shared01.fact892 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact395 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic31 _ _ _ Shared01.fact886 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact396 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic28 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact397 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic28 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact398 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic28 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact399 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic28 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact400 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact401 : CompactSpace (sp34) :=
  propLogic33 _ _ _ Shared03.fact395 Shared01.fact874 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact402 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact403 : ¬(PrespectralSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact404 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic31 _ _ _ Shared01.fact873 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact405 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic28 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic28 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact407 : ¬(Finite (sp34)) :=
  propLogic28 _ _ _ fact27 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact408 : Countable (sp34) :=
  propLogic33 _ _ _ fact12 Shared01.fact876 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact409 : ¬(FirstCountableTopology (sp34)) :=
  propLogic28 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact410 : ¬(SecondCountableTopology (sp34)) :=
  propLogic28 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact411 : ¬(BaireSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact412 : T0Space (sp34) :=
  propLogic33 _ _ _ Shared03.fact408 Shared01.fact888 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact413 : TopologyByExample.TDSpace (sp20) :=
  propLogic54 _ _ _ Shared03.fact406 Shared02.fact809 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact414 : T1Space (sp20) :=
  propLogic54 _ _ _ Shared03.fact402 Shared02.fact812 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic38 _ _ _ Shared02.fact801 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact416 : ¬(T2Space (sp20)) :=
  propLogic40 _ _ _ fact3 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact417 : TopologyByExample.DSpace (sp20) :=
  propLogic54 _ _ _ Shared03.fact403 Shared02.fact797 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic38 _ _ _ Shared02.fact816 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic38 _ _ _ Shared02.fact807 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact420 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic40 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic40 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic40 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic40 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact424 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic40 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact425 : CompactSpace (sp20) :=
  propLogic54 _ _ _ Shared03.fact395 Shared02.fact785 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact426 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic40 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact427 : ¬(PrespectralSpace (sp20)) :=
  propLogic40 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic38 _ _ _ Shared02.fact783 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic40 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact431 : ¬(Finite (sp20)) :=
  propLogic40 _ _ _ fact27 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact432 : Countable (sp20) :=
  propLogic54 _ _ _ fact12 Shared02.fact794 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact433 : ¬(FirstCountableTopology (sp20)) :=
  propLogic40 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact434 : ¬(SecondCountableTopology (sp20)) :=
  propLogic40 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact435 : ¬(BaireSpace (sp20)) :=
  propLogic40 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact436 : T0Space (sp20) :=
  propLogic54 _ _ _ Shared03.fact408 Shared02.fact811 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact437 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic28 _ _ _ Shared03.fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact438 : ¬(T1Space (sp21)) :=
  propLogic28 _ _ _ Shared03.fact327 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic28 _ _ _ Shared03.fact325 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact440 : ¬(T2Space (sp21)) :=
  propLogic28 _ _ _ Shared03.fact328 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact441 : TopologyByExample.DSpace (sp51) :=
  propLogic8 _ _ _ Shared03.fact403 Shared03.fact1004 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact442 : TopologyByExample.DSpace (sp21) :=
  propLogic33 _ _ _ Shared03.fact316 fact441 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact443 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic8 _ _ _ Shared03.fact409 Shared03.fact1006 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact444 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic33 _ _ _ Shared03.fact318 fact443 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact445 : TopologyByExample.SoberSpace (sp51) :=
  propLogic8 _ _ _ fact88 Shared03.fact1005 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact446 : TopologyByExample.SoberSpace (sp21) :=
  propLogic33 _ _ _ Shared03.fact317 fact445 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact447 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic28 _ _ _ Shared03.fact315 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition448 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h905 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h905
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h904 : Nonempty (OnePoint ℚ) := condition109
  have _h906 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic36 _ _ _ _ _ fact10 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact450 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic31 _ _ _ fact449 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact451 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h911 : Nonempty (OnePoint ℚ) := condition109
  have _h912 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact14 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact452 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ _ fact451 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact453 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h917 : Nonempty (OnePoint ℚ) := condition109
  have _h918 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact13 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ _ fact453 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact455 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  have _h923 : Nonempty (OnePoint ℚ) := condition109
  have _h924 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ Shared03.fact400 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic31 _ _ _ fact455 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact457 : CompactSpace (sp51) :=
  propLogic8 _ _ _ Shared03.fact395 Shared02.fact363 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact458 : CompactSpace (sp21) :=
  propLogic33 _ _ _ Shared03.fact71 fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact459 : ¬(LocallyCompactSpace (sp51)) :=
  have _h933 : Nonempty (OnePoint ℚ) := condition109
  have _h934 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic59 _ _ _ Shared03.fact396 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact460 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic31 _ _ _ fact459 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact461 : ¬(PrespectralSpace (sp51)) :=
  have _h939 : Nonempty (OnePoint ℚ) := condition109
  have _h940 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ Shared03.fact397 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact462 : ¬(PrespectralSpace (sp21)) :=
  propLogic31 _ _ _ fact461 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact463 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h945 : Nonempty (OnePoint ℚ) := condition109
  have _h946 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic65 _ _ _ _ _ Shared03.fact1011 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact464 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic31 _ _ _ fact463 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact465 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h951 : Nonempty (OnePoint ℚ) := condition109
  have _h952 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact372 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact466 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ _ fact465 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact467 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic28 _ _ _ Shared03.fact330 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact468 : ¬(Finite (sp21)) :=
  propLogic28 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact469 : Countable (sp51) :=
  propLogic8 _ _ _ fact12 Shared03.fact1026 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact470 : Countable (sp21) :=
  propLogic33 _ _ _ Shared03.fact93 fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact471 : ¬(FirstCountableTopology (sp51)) :=
  have _h965 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic14 _ _ Shared03.fact404 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact472 : ¬(FirstCountableTopology (sp21)) :=
  propLogic31 _ _ _ fact471 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact473 : ¬(SecondCountableTopology (sp51)) :=
  have _h970 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic14 _ _ Shared03.fact405 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact474 : ¬(SecondCountableTopology (sp21)) :=
  propLogic31 _ _ _ fact473 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact475 : ¬(BaireSpace (sp51)) :=
  have _h975 : Nonempty (OnePoint ℚ) := condition109
  have _h976 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic58 _ _ _ _ _ _ _ Shared03.fact394 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact476 : ¬(BaireSpace (sp21)) :=
  propLogic31 _ _ _ fact475 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact477 : T0Space (sp51) :=
  propLogic8 _ _ _ Shared03.fact408 Shared03.fact1050 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact478 : T0Space (sp21) :=
  propLogic33 _ _ _ Shared03.fact135 fact477 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact479 : TopologyByExample.TDSpace (sp51) :=
  propLogic8 _ _ _ Shared03.fact406 Shared02.fact376 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact480 : ¬(T1Space (sp51)) :=
  have _h986 : Nonempty (OnePoint ℚ) := condition109
  have _h987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact377 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h990 : Nonempty (OnePoint ℚ) := condition109
  have _h991 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic92 _ _ _ Shared02.fact371 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact482 : ¬(T2Space (sp51)) :=
  have _h994 : Nonempty (OnePoint ℚ) := condition109
  have _h995 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact378 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact483 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h998 : Nonempty (OnePoint ℚ) := condition109
  have _h999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact8 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1002 : Nonempty (OnePoint ℚ) := condition109
  have _h1003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact381 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact485 : ¬(Finite (sp51)) :=
  have _h1006 : Nonempty (OnePoint ℚ) := condition109
  have _h1007 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact369 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact486 : TopologyByExample.TDSpace (sp59) :=
  propLogic53 _ _ _ Shared03.fact406 Shared02.fact808 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact487 : T1Space (sp59) :=
  propLogic53 _ _ _ Shared03.fact402 Shared02.fact795 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic35 _ _ _ Shared02.fact826 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact489 : ¬(T2Space (sp59)) :=
  propLogic30 _ _ _ fact3 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact490 : TopologyByExample.DSpace (sp59) :=
  propLogic53 _ _ _ Shared03.fact403 Shared02.fact796 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact491 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic53 _ _ _ Shared03.fact409 Shared02.fact836 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact492 : TopologyByExample.SoberSpace (sp59) :=
  propLogic53 _ _ _ fact88 Shared02.fact828 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic30 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact494 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic30 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic30 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact498 : CompactSpace (sp59) :=
  propLogic53 _ _ _ Shared03.fact395 Shared02.fact784 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact499 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact500 : ¬(PrespectralSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact501 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic35 _ _ _ Shared02.fact782 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic30 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic30 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact504 : ¬(Finite (sp59)) :=
  propLogic30 _ _ _ fact27 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact505 : Countable (sp59) :=
  propLogic53 _ _ _ fact12 Shared02.fact793 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact506 : ¬(FirstCountableTopology (sp59)) :=
  propLogic30 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact507 : ¬(SecondCountableTopology (sp59)) :=
  propLogic30 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact508 : ¬(BaireSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact509 : T0Space (sp59) :=
  propLogic53 _ _ _ Shared03.fact408 Shared02.fact810 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact510 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic35 _ _ _ Shared03.fact463 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact511 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact523 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact512 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact467 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact513 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact466 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact514 : ¬(CompactSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact474 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact515 : ¬(PrespectralSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact486 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic35 _ _ _ Shared03.fact516 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic35 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact518 : ¬(Finite (sp19)) :=
  propLogic35 _ _ _ Shared03.fact499 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact519 : Countable (sp19) :=
  propLogic53 _ _ _ Shared03.fact367 Shared03.fact470 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact520 : TopologyByExample.TDSpace (sp64) :=
  propLogic54 _ _ _ Shared02.fact830 Shared03.fact378 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp69)))
private theorem fact521 : T1Space (sp64) :=
  propLogic54 _ _ _ Shared03.fact401 Shared03.fact368 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp69)))
private theorem fact522 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic38 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp69)))
private theorem fact523 : ¬(T2Space (sp64)) :=
  propLogic38 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp69)))
private theorem fact524 : TopologyByExample.DSpace (sp64) :=
  propLogic54 _ _ _ Shared02.fact824 Shared03.fact369 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp69)))
private theorem fact525 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic54 _ _ _ Shared02.fact838 Shared03.fact382 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp69)))
private theorem fact526 : TopologyByExample.SoberSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact398 Shared03.fact377 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp69)))
private theorem fact527 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic1 _ _ Shared03.fact373 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp69)))
private theorem fact528 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic38 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp69)))
private theorem fact529 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic9 _ _ _ Shared03.fact378 fact527 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact530 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic38 _ _ _ fact529 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp69)))
private theorem fact531 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic7 _ _ _ Shared03.fact367 Shared03.fact376 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp69)))
private theorem fact532 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp69)))
private theorem fact533 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic38 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp69)))
private theorem fact534 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic38 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp69)))
private theorem fact535 : TopologyByExample.SoberSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ Shared03.fact357 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensFort)))
private theorem fact536 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ Shared03.fact364 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensFort) :=
  propLogic27 _ _ _ fact535 fact536 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact538 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic95 _ _ _ _ fact537 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact539 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic38 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp69)))
private theorem fact540 : ¬(CompactSpace (sp64)) :=
  propLogic40 _ _ _ Shared00.fact1245 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp69)))
private theorem fact541 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact536 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact542 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic38 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp69)))
private theorem fact543 : ¬(PrespectralSpace (sp69)) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp69)))
private theorem fact544 : ¬(PrespectralSpace (sp64)) :=
  propLogic38 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp69)))
private theorem fact545 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic54 _ _ _ Shared00.fact1244 Shared03.fact358 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp69)))
private theorem fact546 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ Shared03.fact364 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact547 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact546 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact548 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic14 _ _ fact547 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact549 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic38 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp69)))
private theorem fact550 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic38 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp69)))
private theorem fact551 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic5 _ _ _ Shared03.fact360 Shared03.fact363 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact552 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact551 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact553 : ¬(Finite (sp69)) :=
  propLogic15 _ _ fact552 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact554 : ¬(Finite (sp64)) :=
  propLogic38 _ _ _ fact553 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp69)))
private theorem fact555 : Countable (sp64) :=
  propLogic54 _ _ _ Shared03.fact387 Shared03.fact367 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp69)))
private theorem fact556 : ¬(FirstCountableTopology (sp64)) :=
  propLogic38 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp69)))
private theorem fact557 : ¬(SecondCountableTopology (sp64)) :=
  propLogic38 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp69)))
private theorem fact558 : ¬(BaireSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact393 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp69)))
private theorem fact559 : T0Space (sp64) :=
  propLogic54 _ _ _ Shared03.fact407 Shared03.fact380 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp69)))
private theorem fact560 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact830 Shared03.fact406 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact561 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact401 Shared03.fact402 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact562 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact837 fact194 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact563 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact3 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact564 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact824 Shared03.fact403 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact565 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared02.fact838 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact566 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact398 fact88 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact567 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact10 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact569 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact570 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact571 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact572 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic40 _ _ _ Shared00.fact1245 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact573 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact574 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact575 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared00.fact1244 fact208 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact577 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact578 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact579 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact387 fact12 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact580 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact581 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact582 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic38 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact583 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic54 _ _ _ Shared03.fact407 Shared03.fact408 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact584 : TopologyByExample.TDSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact406 Shared03.fact684 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : ¬(T1Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact688 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact1074 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : ¬(T2Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact1083 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact99 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact914 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact915 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact591 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic30 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact592 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact593 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic30 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact594 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic30 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact595 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact596 : CompactSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact395 Shared03.fact74 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact597 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact598 : ¬(PrespectralSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact599 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic53 _ _ _ fact208 Shared03.fact1098 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact600 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic30 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact601 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact1087 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact602 : ¬(Finite (sp61)) :=
  propLogic35 _ _ _ Shared03.fact1073 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact603 : Countable (sp61) :=
  propLogic53 _ _ _ fact12 Shared03.fact95 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact604 : ¬(FirstCountableTopology (sp61)) :=
  propLogic30 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact605 : ¬(SecondCountableTopology (sp61)) :=
  propLogic30 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact606 : ¬(BaireSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact653 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact607 : T0Space (sp61) :=
  propLogic53 _ _ _ Shared03.fact408 Shared03.fact137 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact608 : TopologyByExample.TDSpace (sp70) :=
  propLogic54 _ _ _ Shared03.fact406 Shared03.fact448 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact609 : TopologyByExample.TDSpace (sp47) :=
  propLogic34 _ _ fact608 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition610 : Nonempty (sp70) := by
  have h1259 : Nonempty (OnePoint ℚ) := condition109
  let : Nonempty (OnePoint ℚ) := h1259
  have h1258 : Nonempty (sp70) := inferInstance
  exact h1258
private theorem fact611 : ¬(T1Space (sp47)) :=
  have _h1260 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact612 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1263 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact613 : ¬(T2Space (sp47)) :=
  have _h1266 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact614 : TopologyByExample.DSpace (sp70) :=
  propLogic54 _ _ _ Shared03.fact403 Shared03.fact416 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact615 : TopologyByExample.DSpace (sp47) :=
  propLogic34 _ _ fact614 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact616 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic32 _ _ fact616 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact618 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact418 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic32 _ _ fact618 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact620 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic38 _ _ _ Shared03.fact413 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic32 _ _ fact620 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact622 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact449 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic32 _ _ fact622 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact624 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact625 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic32 _ _ fact624 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact626 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact419 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic32 _ _ fact626 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact628 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic32 _ _ fact628 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact630 : CompactSpace (sp47) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact631 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic32 _ _ fact631 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact633 : ¬(PrespectralSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact634 : ¬(PrespectralSpace (sp47)) :=
  propLogic32 _ _ fact633 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact635 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic54 _ _ _ fact208 Shared03.fact430 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact636 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic34 _ _ fact635 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact637 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact638 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic32 _ _ fact637 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1319 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact640 : ¬(Finite (sp70)) :=
  propLogic38 _ _ _ Shared03.fact441 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact641 : ¬(Finite (sp47)) :=
  propLogic32 _ _ fact640 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact642 : Countable (sp70) :=
  propLogic54 _ _ _ fact12 Shared03.fact422 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact643 : Countable (sp47) :=
  propLogic34 _ _ fact642 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact644 : ¬(FirstCountableTopology (sp70)) :=
  propLogic40 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact645 : ¬(FirstCountableTopology (sp47)) :=
  propLogic32 _ _ fact644 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact646 : ¬(SecondCountableTopology (sp70)) :=
  propLogic40 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact647 : ¬(SecondCountableTopology (sp47)) :=
  propLogic32 _ _ fact646 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact648 : ¬(BaireSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact426 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact649 : ¬(BaireSpace (sp47)) :=
  propLogic32 _ _ fact648 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact650 : T0Space (sp70) :=
  propLogic54 _ _ _ Shared03.fact408 Shared03.fact454 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact651 : T0Space (sp47) :=
  propLogic34 _ _ fact650 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact652 : T1Space (sp70) :=
  propLogic54 _ _ _ Shared03.fact402 Shared03.fact415 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic38 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact654 : ¬(T2Space (sp70)) :=
  propLogic38 _ _ _ Shared02.fact260 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : CompactSpace (sp70) :=
  propLogic54 _ _ _ Shared03.fact395 Shared03.fact622 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic38 _ _ _ Shared02.fact262 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic40 _ _ _ Shared03.fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact658 : ¬(T1Space (sp60)) :=
  propLogic40 _ _ _ Shared03.fact327 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact659 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic40 _ _ _ Shared03.fact325 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact660 : ¬(T2Space (sp60)) :=
  propLogic40 _ _ _ Shared03.fact328 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact661 : TopologyByExample.DSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact316 Shared03.fact403 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact662 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact318 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact663 : TopologyByExample.SoberSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact317 fact88 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact664 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic40 _ _ _ Shared03.fact315 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact665 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic38 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact666 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic38 _ _ _ fact14 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact667 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic38 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact668 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact400 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact669 : CompactSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact71 Shared03.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact670 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact671 : ¬(PrespectralSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact672 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact320 fact208 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact673 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic38 _ _ _ fact22 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact674 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic40 _ _ _ Shared03.fact330 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact675 : ¬(Finite (sp60)) :=
  propLogic40 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact676 : Countable (sp60) :=
  propLogic54 _ _ _ Shared03.fact93 fact12 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact677 : ¬(FirstCountableTopology (sp60)) :=
  propLogic38 _ _ _ Shared03.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact678 : ¬(SecondCountableTopology (sp60)) :=
  propLogic38 _ _ _ Shared03.fact405 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact679 : ¬(BaireSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact680 : T0Space (sp60) :=
  propLogic54 _ _ _ Shared03.fact135 Shared03.fact408 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact681 : TopologyByExample.TDSpace (sp65) :=
  propLogic34 _ _ Shared03.fact406 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact682 : ¬(T1Space (sp65)) :=
  have _h1406 : Nonempty (OnePoint ℚ) := condition109
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact683 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1409 : Nonempty (OnePoint ℚ) := condition109
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact684 : ¬(T2Space (sp65)) :=
  have _h1412 : Nonempty (OnePoint ℚ) := condition109
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact685 : TopologyByExample.DSpace (sp65) :=
  propLogic34 _ _ Shared03.fact403 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact686 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic34 _ _ Shared03.fact409 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact687 : TopologyByExample.SoberSpace (sp65) :=
  propLogic34 _ _ fact88 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact688 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic32 _ _ fact8 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact689 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic32 _ _ fact10 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact690 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic32 _ _ fact14 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact691 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic32 _ _ fact13 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact692 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic32 _ _ Shared03.fact400 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact693 : CompactSpace (sp65) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact694 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic32 _ _ Shared03.fact396 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact695 : ¬(PrespectralSpace (sp65)) :=
  propLogic32 _ _ Shared03.fact397 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact696 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic34 _ _ fact208 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact697 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic32 _ _ fact22 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact698 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1441 : Nonempty (OnePoint ℚ) := condition109
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact699 : ¬(Finite (sp65)) :=
  propLogic32 _ _ fact27 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact700 : Countable (sp65) :=
  propLogic34 _ _ fact12 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact701 : ¬(FirstCountableTopology (sp65)) :=
  propLogic32 _ _ Shared03.fact404 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact702 : ¬(SecondCountableTopology (sp65)) :=
  propLogic32 _ _ Shared03.fact405 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact703 : ¬(BaireSpace (sp65)) :=
  propLogic32 _ _ Shared03.fact394 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact704 : T0Space (sp65) :=
  propLogic34 _ _ Shared03.fact408 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact705 : TopologyByExample.TDSpace (sp57) :=
  propLogic54 _ _ _ Shared03.fact406 Shared03.fact378 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact706 : T1Space (sp57) :=
  propLogic54 _ _ _ Shared03.fact402 Shared03.fact368 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic38 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact708 : ¬(T2Space (sp57)) :=
  propLogic38 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact709 : TopologyByExample.DSpace (sp57) :=
  propLogic54 _ _ _ Shared03.fact403 Shared03.fact369 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact710 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic54 _ _ _ Shared03.fact409 Shared03.fact382 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact711 : TopologyByExample.SoberSpace (sp57) :=
  propLogic54 _ _ _ fact88 Shared03.fact377 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact712 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic38 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact713 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic38 _ _ _ fact529 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact714 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic38 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact715 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic38 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact716 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic38 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact717 : CompactSpace (sp57) :=
  propLogic54 _ _ _ Shared03.fact395 Shared03.fact359 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact718 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic38 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact719 : ¬(PrespectralSpace (sp57)) :=
  propLogic38 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact720 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic54 _ _ _ fact208 Shared03.fact358 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact721 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic38 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact722 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic38 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact723 : ¬(Finite (sp57)) :=
  propLogic38 _ _ _ fact553 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact724 : Countable (sp57) :=
  propLogic54 _ _ _ fact12 Shared03.fact367 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact725 : ¬(FirstCountableTopology (sp57)) :=
  propLogic38 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact726 : ¬(SecondCountableTopology (sp57)) :=
  propLogic38 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact727 : ¬(BaireSpace (sp57)) :=
  propLogic40 _ _ _ Shared03.fact394 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact728 : T0Space (sp57) :=
  propLogic54 _ _ _ Shared03.fact408 Shared03.fact380 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp69)))
private theorem fact729 : TopologyByExample.TDSpace (sp22) :=
  propLogic33 _ _ _ Shared03.fact1184 Shared01.fact777 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact730 : ¬(T1Space (sp22)) :=
  propLogic31 _ _ _ Shared01.fact780 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact731 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic31 _ _ _ Shared01.fact768 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact732 : ¬(T2Space (sp22)) :=
  propLogic31 _ _ _ Shared01.fact782 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact733 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic31 _ _ _ Shared01.fact758 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact734 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic31 _ _ _ Shared01.fact783 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact735 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic31 _ _ _ Shared01.fact774 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact736 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1135 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact737 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1178 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact738 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact739 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1147 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact740 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic33 _ _ _ Shared03.fact1158 Shared01.fact753 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact741 : ¬(CompactSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact742 : LocallyCompactSpace (sp22) :=
  propLogic33 _ _ _ Shared01.fact659 Shared01.fact769 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact743 : ¬(PrespectralSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact744 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic33 _ _ _ Shared01.fact644 Shared01.fact744 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact745 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact746 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic28 _ _ _ Shared01.fact672 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact747 : ¬(Finite (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1170 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact748 : ¬(Countable (sp22)) :=
  propLogic28 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact749 : FirstCountableTopology (sp22) :=
  propLogic33 _ _ _ Shared01.fact658 Shared01.fact764 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact750 : ¬(SecondCountableTopology (sp22)) :=
  propLogic31 _ _ _ Shared01.fact772 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact751 : ¬(BaireSpace (sp22)) :=
  propLogic31 _ _ _ Shared01.fact737 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact752 : T0Space (sp22) :=
  propLogic33 _ _ _ Shared03.fact1188 Shared01.fact778 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact753 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact1462 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact754 : ¬(T1Space (sp7)) :=
  propLogic40 _ _ _ Shared03.fact688 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact755 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1074 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact756 : ¬(T2Space (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1083 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact757 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact99 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact758 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact914 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact759 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact915 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact760 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic38 _ _ _ Shared00.fact1426 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact761 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic54 _ _ _ Shared03.fact908 Shared03.fact1337 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact762 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact1427 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact763 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact1430 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact764 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared03.fact88 Shared00.fact1441 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact765 : CompactSpace (sp7) :=
  propLogic54 _ _ _ Shared03.fact74 Shared03.fact1326 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact766 : LocallyCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared03.fact87 Shared00.fact1452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact767 : PrespectralSpace (sp7) :=
  propLogic54 _ _ _ Shared03.fact662 Shared00.fact1437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact768 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic54 _ _ _ Shared03.fact1098 Shared03.fact1323 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact769 : TopologicalSpace.NoetherianSpace (sp7) :=
  propLogic54 _ _ _ Shared03.fact73 Shared00.fact1453 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact770 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1087 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact771 : ¬(Finite (sp7)) :=
  propLogic40 _ _ _ Shared03.fact1073 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact772 : ¬(Countable (sp7)) :=
  propLogic38 _ _ _ Shared00.fact1443 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact773 : FirstCountableTopology (sp7) :=
  propLogic54 _ _ _ Shared03.fact894 Shared03.fact1333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact774 : ¬(SecondCountableTopology (sp7)) :=
  propLogic38 _ _ _ Shared03.fact1342 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact775 : ¬(BaireSpace (sp7)) :=
  propLogic40 _ _ _ Shared03.fact653 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact776 : T0Space (sp7) :=
  propLogic54 _ _ _ Shared03.fact137 Shared03.fact1348 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact777 : TopologyByExample.TDSpace (sp43) :=
  propLogic33 _ _ _ Shared03.fact1184 Shared03.fact636 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : T1Space (sp43) :=
  propLogic33 _ _ _ Shared01.fact670 Shared03.fact638 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact630 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact780 : ¬(T2Space (sp43)) :=
  propLogic31 _ _ _ Shared03.fact639 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact781 : TopologyByExample.DSpace (sp43) :=
  propLogic33 _ _ _ Shared03.fact1166 Shared03.fact627 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact640 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact783 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact635 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact784 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1135 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact785 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1178 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact786 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1147 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact788 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic33 _ _ _ Shared03.fact1158 Shared03.fact625 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact789 : ¬(CompactSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact790 : LocallyCompactSpace (sp43) :=
  propLogic33 _ _ _ Shared01.fact659 Shared03.fact631 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact791 : ¬(PrespectralSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact792 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact621 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact794 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic28 _ _ _ Shared01.fact672 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact795 : ¬(Finite (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1170 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact796 : ¬(Countable (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact797 : FirstCountableTopology (sp43) :=
  propLogic33 _ _ _ Shared01.fact658 Shared03.fact629 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact798 : SecondCountableTopology (sp43) :=
  propLogic33 _ _ _ Shared01.fact664 Shared03.fact634 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact799 : ¬(BaireSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact619 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact800 : T0Space (sp43) :=
  propLogic33 _ _ _ Shared03.fact1188 Shared03.fact637 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact801 : TopologyByExample.TDSpace (sp5) :=
  propLogic54 _ _ _ Shared03.fact378 Shared02.fact592 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact802 : ¬(T1Space (sp5)) :=
  propLogic38 _ _ _ Shared02.fact594 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic40 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact804 : ¬(T2Space (sp5)) :=
  propLogic40 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact805 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic38 _ _ _ Shared02.fact577 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact806 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic38 _ _ _ Shared02.fact597 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact807 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic38 _ _ _ Shared02.fact591 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact808 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic40 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact809 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic40 _ _ _ fact529 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact810 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic40 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact811 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic40 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact812 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic40 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact813 : CompactSpace (sp5) :=
  propLogic54 _ _ _ Shared03.fact359 Shared02.fact572 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact814 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic40 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact815 : ¬(PrespectralSpace (sp5)) :=
  propLogic40 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact816 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic38 _ _ _ Shared02.fact570 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic40 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact818 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic40 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact819 : ¬(Finite (sp5)) :=
  propLogic40 _ _ _ fact553 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact820 : ¬(Countable (sp5)) :=
  propLogic38 _ _ _ Shared02.fact576 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact821 : ¬(FirstCountableTopology (sp5)) :=
  propLogic40 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact822 : ¬(SecondCountableTopology (sp5)) :=
  propLogic40 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact823 : BaireSpace (sp5) :=
  propLogic54 _ _ _ Shared03.fact356 Shared02.fact568 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact824 : T0Space (sp5) :=
  propLogic54 _ _ _ Shared03.fact380 Shared02.fact593 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact825 : TopologyByExample.TDSpace (sp32) :=
  propLogic8 _ _ _ Shared03.fact378 Shared02.fact376 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact826 : TopologyByExample.TDSpace (sp14) :=
  propLogic54 _ _ _ Shared03.fact679 fact825 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition827 : Nonempty (sp69) := by
  have h1701 : Nonempty (sp69) := inferInstance
  exact h1701
private theorem fact828 : ¬(T1Space (sp32)) :=
  have _h1702 : Nonempty (sp69) := condition827
  have _h1703 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact377 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact829 : ¬(T1Space (sp14)) :=
  propLogic38 _ _ _ fact828 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact830 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact676 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact831 : ¬(T2Space (sp14)) :=
  propLogic40 _ _ _ Shared03.fact690 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact832 : TopologyByExample.DSpace (sp32) :=
  propLogic8 _ _ _ Shared03.fact369 Shared03.fact1004 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact833 : TopologyByExample.DSpace (sp14) :=
  propLogic54 _ _ _ Shared03.fact647 fact832 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact834 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact835 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact649 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact836 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic40 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact837 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact680 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact838 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact839 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact840 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  have _h1728 : Nonempty (sp69) := condition827
  have _h1729 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact538 («conditional_rule.product-core-compact» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic38 _ _ _ fact840 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact842 : CompactSpace (sp32) :=
  propLogic8 _ _ _ Shared03.fact359 Shared02.fact363 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact843 : CompactSpace (sp14) :=
  propLogic54 _ _ _ Shared03.fact659 fact842 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact844 : ¬(LocallyCompactSpace (sp32)) :=
  have _h1738 : Nonempty (sp69) := condition827
  have _h1739 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic59 _ _ _ fact541 («conditional_rule.product-locally-compact-factors» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact845 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic38 _ _ _ fact844 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact846 : ¬(PrespectralSpace (sp32)) :=
  have _h1744 : Nonempty (sp69) := condition827
  have _h1745 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact543 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact847 : ¬(PrespectralSpace (sp14)) :=
  propLogic38 _ _ _ fact846 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact848 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  have _h1750 : Nonempty (sp69) := condition827
  have _h1751 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic65 _ _ _ _ _ Shared03.fact1011 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact849 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic38 _ _ _ fact848 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  have _h1756 : Nonempty (sp69) := condition827
  have _h1757 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact372 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact851 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic38 _ _ _ fact850 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact694 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact853 : ¬(Finite (sp14)) :=
  propLogic40 _ _ _ Shared03.fact673 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact854 : ¬(Countable (sp14)) :=
  propLogic40 _ _ _ Shared03.fact669 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact855 : ¬(FirstCountableTopology (sp14)) :=
  propLogic40 _ _ _ Shared03.fact642 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact856 : ¬(SecondCountableTopology (sp14)) :=
  propLogic40 _ _ _ Shared03.fact672 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact857 : BaireSpace (sp32) :=
  have _h1772 : Nonempty (sp69) := condition827
  have _h1773 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic61 _ _ _ _ _ _ _ Shared03.fact356 Shared03.fact1001 Shared03.fact1006 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : BaireSpace (sp14) :=
  propLogic54 _ _ _ Shared02.fact639 fact857 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact859 : T0Space (sp32) :=
  propLogic8 _ _ _ Shared03.fact380 Shared03.fact1050 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact860 : T0Space (sp14) :=
  propLogic54 _ _ _ Shared03.fact686 fact859 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp32)))
private theorem fact861 : TopologyByExample.TDSpace (sp36) :=
  propLogic8 _ _ _ Shared03.fact378 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact862 : TopologyByExample.TDSpace (sp17) :=
  propLogic54 _ _ _ Shared03.fact679 fact861 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact863 : T1Space (sp36) :=
  propLogic8 _ _ _ Shared03.fact368 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact864 : T1Space (sp17) :=
  propLogic54 _ _ _ Shared03.fact646 fact863 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact865 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic40 _ _ _ Shared03.fact676 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact866 : ¬(T2Space (sp17)) :=
  propLogic40 _ _ _ Shared03.fact690 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact867 : TopologyByExample.DSpace (sp36) :=
  propLogic8 _ _ _ Shared03.fact369 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact868 : TopologyByExample.DSpace (sp17) :=
  propLogic54 _ _ _ Shared03.fact647 fact867 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact869 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic40 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact870 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic40 _ _ _ Shared03.fact649 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact871 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic40 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact872 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic40 _ _ _ Shared03.fact680 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact873 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic40 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact874 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic40 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact875 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  have _h1810 : Nonempty (sp69) := condition827
  have _h1811 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic30 _ _ _ fact538 («conditional_rule.product-core-compact» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact876 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic38 _ _ _ fact875 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact877 : CompactSpace (sp36) :=
  propLogic8 _ _ _ Shared03.fact359 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact878 : CompactSpace (sp17) :=
  propLogic54 _ _ _ Shared03.fact659 fact877 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact879 : ¬(LocallyCompactSpace (sp36)) :=
  have _h1820 : Nonempty (sp69) := condition827
  have _h1821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic59 _ _ _ fact541 («conditional_rule.product-locally-compact-factors» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact880 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic38 _ _ _ fact879 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact881 : ¬(PrespectralSpace (sp36)) :=
  have _h1826 : Nonempty (sp69) := condition827
  have _h1827 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic30 _ _ _ fact543 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact882 : ¬(PrespectralSpace (sp17)) :=
  propLogic38 _ _ _ fact881 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact883 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h1832 : Nonempty (sp69) := condition827
  have _h1833 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic65 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact884 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic38 _ _ _ fact883 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h1838 : Nonempty (sp69) := condition827
  have _h1839 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic38 _ _ _ fact885 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic40 _ _ _ Shared03.fact694 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact888 : ¬(Finite (sp17)) :=
  propLogic40 _ _ _ Shared03.fact673 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact889 : ¬(Countable (sp17)) :=
  propLogic40 _ _ _ Shared03.fact669 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact890 : ¬(FirstCountableTopology (sp17)) :=
  propLogic40 _ _ _ Shared03.fact642 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact891 : ¬(SecondCountableTopology (sp17)) :=
  propLogic40 _ _ _ Shared03.fact672 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact892 : BaireSpace (sp36) :=
  have _h1854 : Nonempty (sp69) := condition827
  have _h1855 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic61 _ _ _ _ _ _ _ Shared03.fact356 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact893 : BaireSpace (sp17) :=
  propLogic54 _ _ _ Shared02.fact639 fact892 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact894 : T0Space (sp36) :=
  propLogic8 _ _ _ Shared03.fact380 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact895 : T0Space (sp17) :=
  propLogic54 _ _ _ Shared03.fact686 fact894 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact896 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact897 : ¬(T1Space (sp12)) :=
  propLogic28 _ _ _ Shared03.fact836 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact898 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1868 : Nonempty (sp69) := condition827
  have _h1869 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic92 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact899 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic31 _ _ _ fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact900 : ¬(T2Space (sp36)) :=
  have _h1874 : Nonempty (sp69) := condition827
  have _h1875 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact901 : ¬(T2Space (sp12)) :=
  propLogic31 _ _ _ fact900 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact902 : TopologyByExample.DSpace (sp12) :=
  propLogic33 _ _ _ Shared03.fact825 fact867 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact903 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic8 _ _ _ Shared03.fact382 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact904 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic33 _ _ _ Shared03.fact814 fact903 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact905 : TopologyByExample.SoberSpace (sp36) :=
  propLogic8 _ _ _ Shared03.fact377 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact906 : TopologyByExample.SoberSpace (sp12) :=
  propLogic33 _ _ _ Shared03.fact813 fact905 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact907 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h1890 : Nonempty (sp69) := condition827
  have _h1891 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact908 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic31 _ _ _ fact907 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact909 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h1896 : Nonempty (sp69) := condition827
  have _h1897 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic64 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic31 _ _ _ fact909 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h1902 : Nonempty (sp69) := condition827
  have _h1903 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact912 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic31 _ _ _ fact911 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact913 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h1908 : Nonempty (sp69) := condition827
  have _h1909 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact914 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic31 _ _ _ fact913 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact915 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic31 _ _ _ fact875 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact916 : CompactSpace (sp12) :=
  propLogic33 _ _ _ Shared03.fact872 fact877 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact917 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic31 _ _ _ fact879 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact918 : ¬(PrespectralSpace (sp12)) :=
  propLogic31 _ _ _ fact881 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact919 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic31 _ _ _ fact883 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic31 _ _ _ fact885 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1926 : Nonempty (sp69) := condition827
  have _h1927 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact922 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic31 _ _ _ fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact923 : ¬(Finite (sp36)) :=
  have _h1932 : Nonempty (sp69) := condition827
  have _h1933 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact924 : ¬(Finite (sp12)) :=
  propLogic31 _ _ _ fact923 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact925 : ¬(Countable (sp36)) :=
  have _h1938 : Nonempty (sp69) := condition827
  have _h1939 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic35 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact926 : ¬(Countable (sp12)) :=
  propLogic31 _ _ _ fact925 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact927 : ¬(FirstCountableTopology (sp36)) :=
  have _h1944 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic14 _ _ Shared03.fact373 («conditional_rule.product-first-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact928 : ¬(FirstCountableTopology (sp12)) :=
  propLogic31 _ _ _ fact927 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact929 : ¬(SecondCountableTopology (sp36)) :=
  have _h1949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition110
  propLogic14 _ _ Shared03.fact376 («conditional_rule.product-second-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact930 : ¬(SecondCountableTopology (sp12)) :=
  propLogic31 _ _ _ fact929 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact931 : BaireSpace (sp12) :=
  propLogic33 _ _ _ Shared03.fact870 fact892 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact932 : T0Space (sp12) :=
  propLogic33 _ _ _ Shared03.fact824 fact894 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp36)))
private theorem fact933 : TopologyByExample.TDSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact1184 Shared03.fact378 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact934 : T1Space (sp63) :=
  propLogic54 _ _ _ Shared01.fact670 Shared03.fact368 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact936 : ¬(T2Space (sp63)) :=
  propLogic38 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact937 : TopologyByExample.DSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact1166 Shared03.fact369 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact938 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic54 _ _ _ Shared01.fact671 Shared03.fact382 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact939 : TopologyByExample.SoberSpace (sp63) :=
  propLogic54 _ _ _ Shared01.fact666 Shared03.fact377 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic38 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic38 _ _ _ fact529 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic38 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic38 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact944 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic38 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact945 : ¬(CompactSpace (sp63)) :=
  propLogic40 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact946 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic38 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact947 : ¬(PrespectralSpace (sp63)) :=
  propLogic38 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact948 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic54 _ _ _ Shared01.fact644 Shared03.fact358 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic38 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact951 : ¬(Finite (sp63)) :=
  propLogic38 _ _ _ fact553 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact952 : ¬(Countable (sp63)) :=
  propLogic40 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact953 : ¬(FirstCountableTopology (sp63)) :=
  propLogic38 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact954 : ¬(SecondCountableTopology (sp63)) :=
  propLogic38 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact955 : BaireSpace (sp63) :=
  propLogic54 _ _ _ Shared01.fact638 Shared03.fact356 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact956 : T0Space (sp63) :=
  propLogic54 _ _ _ Shared03.fact1188 Shared03.fact380 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact957 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact958 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact957 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact959 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact960 : R0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact959 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact961 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact962 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact961 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact963 : T0Space TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact962 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact964 : T1Space TopologyByExample.SequentialFan :=
  propLogic20 _ _ _ fact960 fact963 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact965 : T1Space (sp67) :=
  propLogic17 _ _ fact964 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact966 : TopologyByExample.TDSpace (sp67) :=
  propLogic0 _ _ fact965 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp67)))
private theorem fact967 : TopologyByExample.TDSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact1184 fact966 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact968 : T1Space (sp58) :=
  propLogic54 _ _ _ Shared01.fact670 fact965 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact969 : TopologyByExample.KCSpace (sp67) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact970 : TopologyByExample.KCSpace (sp58) :=
  propLogic54 _ _ _ Shared01.fact643 fact969 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact971 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact972 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact971 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact973 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic47 _ _ _ fact959 fact972 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact974 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact975 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic25 _ _ _ fact973 fact974 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact976 : ¬(T2Space (sp67)) :=
  propLogic106 _ _ _ fact975 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact977 : ¬(T2Space (sp58)) :=
  propLogic38 _ _ _ fact976 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact978 : TopologyByExample.DSpace (sp67) :=
  propLogic0 _ _ fact965 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp67)))
private theorem fact979 : TopologyByExample.DSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact1166 fact978 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact980 : T25Space TopologyByExample.SequentialFan :=
  propLogic10 _ _ _ fact963 fact959 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact981 : T2Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact980 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact982 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic96 _ _ _ _ _ _ _ _ _ _ fact981 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact983 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic54 _ _ _ Shared01.fact671 fact982 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact984 : TopologyByExample.SoberSpace (sp67) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ fact981 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact985 : TopologyByExample.SoberSpace (sp58) :=
  propLogic54 _ _ _ Shared01.fact666 fact984 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact986 : ¬(FirstCountableTopology (sp67)) :=
  propLogic14 _ _ fact974 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact987 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp67)))
private theorem fact988 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic38 _ _ _ fact987 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact989 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic9 _ _ _ fact966 fact987 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp67)))
private theorem fact990 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic38 _ _ _ fact989 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact991 : Countable (sp67) :=
  propLogic17 _ _ fact971 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact992 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact974 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact993 : ¬(SecondCountableTopology (sp67)) :=
  propLogic14 _ _ fact992 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact994 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic7 _ _ _ fact991 fact993 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp67)))
private theorem fact995 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic1 _ _ fact994 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp67)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic38 _ _ _ fact995 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic38 _ _ _ fact994 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact998 : TopologyByExample.SoberSpace TopologyByExample.SequentialFan :=
  propLogic12 _ _ _ fact962 fact963 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.SequentialFan)))
private theorem fact999 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1000 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.SequentialFan) :=
  propLogic27 _ _ _ fact998 fact999 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1001 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic95 _ _ _ _ fact1000 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1002 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic38 _ _ _ fact1001 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1003 : ¬(CompactSpace (sp58)) :=
  propLogic40 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1004 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact999 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1005 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic38 _ _ _ fact1004 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1006 : ¬(PrespectralSpace (sp67)) :=
  propLogic1 _ _ fact1004 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp67)))
private theorem fact1007 : ¬(PrespectralSpace (sp58)) :=
  propLogic38 _ _ _ fact1006 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1008 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic103 _ _ _ _ _ _ _ _ _ _ fact981 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1009 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic54 _ _ _ Shared01.fact644 fact1008 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1010 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact962 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact1011 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1012 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic128 _ _ _ _ _ fact971 fact964 fact1010 fact1011 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic14 _ _ fact1012 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact1014 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic38 _ _ _ fact1013 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1015 : ¬(CompletelyRegularSpace (sp67)) :=
  propLogic104 _ _ _ _ fact964 fact975 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact1016 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp67)))
private theorem fact1017 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic38 _ _ _ fact1016 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1018 : ¬(Finite (sp67)) :=
  propLogic15 _ _ fact1011 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1019 : ¬(Finite (sp58)) :=
  propLogic38 _ _ _ fact1018 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1020 : ¬(Countable (sp58)) :=
  propLogic40 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1021 : ¬(FirstCountableTopology (sp58)) :=
  propLogic38 _ _ _ fact986 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1022 : ¬(SecondCountableTopology (sp58)) :=
  propLogic38 _ _ _ fact993 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1023 : BaireSpace (sp67) :=
  propLogic22 _ _ fact1010 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact1024 : BaireSpace (sp58) :=
  propLogic54 _ _ _ Shared01.fact638 fact1023 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1025 : T0Space (sp67) :=
  propLogic17 _ _ fact963 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1026 : T0Space (sp58) :=
  propLogic54 _ _ _ Shared03.fact1188 fact1025 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact1027 : TopologyByExample.TDSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact378 Shared02.fact219 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1028 : ¬(T1Space (sp25)) :=
  propLogic35 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1029 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic35 _ _ _ Shared03.fact594 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1030 : ¬(T2Space (sp25)) :=
  propLogic35 _ _ _ Shared03.fact606 («conditional_rule.sum-t2» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1031 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic35 _ _ _ Shared03.fact585 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1032 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic35 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1033 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic35 _ _ _ Shared03.fact600 («conditional_rule.sum-sober» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1034 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic30 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1035 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic35 _ _ _ Shared03.fact587 («conditional_rule.sum-scott» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1036 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic30 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1037 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic30 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1038 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic30 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1039 : CompactSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact359 Shared03.fact575 («conditional_rule.sum-compact» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1040 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic30 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1041 : ¬(PrespectralSpace (sp25)) :=
  propLogic30 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1042 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact358 Shared02.fact198 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1043 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic30 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1044 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic35 _ _ _ Shared03.fact614 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1045 : ¬(Finite (sp25)) :=
  propLogic35 _ _ _ Shared03.fact588 («conditional_rule.sum-finite» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1046 : ¬(Countable (sp25)) :=
  propLogic35 _ _ _ Shared03.fact583 («conditional_rule.sum-countable» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1047 : ¬(FirstCountableTopology (sp25)) :=
  propLogic30 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1048 : ¬(SecondCountableTopology (sp25)) :=
  propLogic35 _ _ _ Shared03.fact598 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1049 : BaireSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact356 Shared03.fact568 («conditional_rule.sum-baire» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1050 : T0Space (sp25) :=
  propLogic53 _ _ _ Shared03.fact380 Shared03.fact592 («conditional_rule.sum-t0» (X := (sp69)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1051 : TopologyByExample.TDSpace (sp50) :=
  propLogic53 _ _ _ Shared03.fact679 Shared03.fact378 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1052 : T1Space (sp50) :=
  propLogic53 _ _ _ Shared03.fact646 Shared03.fact368 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1053 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact676 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1054 : ¬(T2Space (sp50)) :=
  propLogic30 _ _ _ Shared03.fact690 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1055 : TopologyByExample.DSpace (sp50) :=
  propLogic53 _ _ _ Shared03.fact647 Shared03.fact369 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1056 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1057 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact649 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1058 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic30 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1059 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact680 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1060 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1061 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1062 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic35 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1063 : CompactSpace (sp50) :=
  propLogic53 _ _ _ Shared03.fact659 Shared03.fact359 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1064 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic35 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1065 : ¬(PrespectralSpace (sp50)) :=
  propLogic35 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1066 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic53 _ _ _ Shared00.fact400 Shared03.fact358 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1067 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic35 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact694 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1069 : ¬(Finite (sp50)) :=
  propLogic30 _ _ _ Shared03.fact673 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1070 : ¬(Countable (sp50)) :=
  propLogic30 _ _ _ Shared03.fact669 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1071 : ¬(FirstCountableTopology (sp50)) :=
  propLogic30 _ _ _ Shared03.fact642 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1072 : ¬(SecondCountableTopology (sp50)) :=
  propLogic30 _ _ _ Shared03.fact672 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1073 : BaireSpace (sp50) :=
  propLogic53 _ _ _ Shared02.fact639 Shared03.fact356 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1074 : T0Space (sp50) :=
  propLogic53 _ _ _ Shared03.fact686 Shared03.fact380 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp69)))
private theorem fact1075 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic40 _ _ _ Shared03.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1076 : ¬(T1Space (sp45)) :=
  propLogic40 _ _ _ Shared03.fact836 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1077 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1078 : ¬(T2Space (sp45)) :=
  propLogic38 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1079 : TopologyByExample.DSpace (sp45) :=
  propLogic54 _ _ _ Shared03.fact825 Shared03.fact369 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1080 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic54 _ _ _ Shared03.fact814 Shared03.fact382 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1081 : TopologyByExample.SoberSpace (sp45) :=
  propLogic54 _ _ _ Shared03.fact813 Shared03.fact377 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1082 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic38 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1083 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic38 _ _ _ fact529 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1084 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic38 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1085 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic38 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1086 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic38 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1087 : CompactSpace (sp45) :=
  propLogic54 _ _ _ Shared03.fact872 Shared03.fact359 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1088 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic38 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1089 : ¬(PrespectralSpace (sp45)) :=
  propLogic38 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1090 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic54 _ _ _ Shared03.fact871 Shared03.fact358 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1091 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic38 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1092 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1093 : ¬(Finite (sp45)) :=
  propLogic38 _ _ _ fact553 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1094 : ¬(Countable (sp45)) :=
  propLogic40 _ _ _ Shared03.fact820 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1095 : ¬(FirstCountableTopology (sp45)) :=
  propLogic38 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1096 : ¬(SecondCountableTopology (sp45)) :=
  propLogic38 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1097 : BaireSpace (sp45) :=
  propLogic54 _ _ _ Shared03.fact870 Shared03.fact356 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1098 : T0Space (sp45) :=
  propLogic54 _ _ _ Shared03.fact824 Shared03.fact380 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact1099 : TopologyByExample.TDSpace (sp53) :=
  propLogic53 _ _ _ Shared00.fact1512 Shared03.fact378 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1100 : T1Space (sp53) :=
  propLogic53 _ _ _ Shared00.fact1514 Shared03.fact368 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1101 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic35 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1102 : ¬(T2Space (sp53)) :=
  propLogic35 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1103 : TopologyByExample.DSpace (sp53) :=
  propLogic53 _ _ _ Shared00.fact1510 Shared03.fact369 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1104 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic53 _ _ _ Shared00.fact1515 Shared03.fact382 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1105 : TopologyByExample.SoberSpace (sp53) :=
  propLogic53 _ _ _ Shared00.fact1511 Shared03.fact377 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1106 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic35 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1107 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic35 _ _ _ fact529 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1108 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic35 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1109 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic35 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1110 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic35 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1111 : CompactSpace (sp53) :=
  propLogic53 _ _ _ Shared00.fact1508 Shared03.fact359 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1112 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic35 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1113 : ¬(PrespectralSpace (sp53)) :=
  propLogic35 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1114 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic53 _ _ _ Shared00.fact1507 Shared03.fact358 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1115 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic35 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic35 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1117 : ¬(Finite (sp53)) :=
  propLogic35 _ _ _ fact553 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1118 : ¬(Countable (sp53)) :=
  propLogic30 _ _ _ Shared00.fact1509 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1119 : ¬(FirstCountableTopology (sp53)) :=
  propLogic35 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1120 : ¬(SecondCountableTopology (sp53)) :=
  propLogic35 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1121 : BaireSpace (sp53) :=
  propLogic53 _ _ _ Shared00.fact1504 Shared03.fact356 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1122 : T0Space (sp53) :=
  propLogic53 _ _ _ Shared00.fact1513 Shared03.fact380 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp69)))
private theorem fact1123 : TopologyByExample.TDSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1512 fact966 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1124 : T1Space (sp49) :=
  propLogic53 _ _ _ Shared00.fact1514 fact965 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1125 : TopologyByExample.KCSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1506 fact969 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1126 : ¬(T2Space (sp49)) :=
  propLogic35 _ _ _ fact976 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1127 : TopologyByExample.DSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1510 fact978 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1128 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1515 fact982 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1129 : TopologyByExample.SoberSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1511 fact984 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic35 _ _ _ fact987 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1131 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic35 _ _ _ fact989 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic35 _ _ _ fact995 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1133 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic35 _ _ _ fact994 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1134 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic35 _ _ _ fact1001 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1135 : CompactSpace (sp67) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1136 : CompactSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1508 fact1135 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1137 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic35 _ _ _ fact1004 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1138 : ¬(PrespectralSpace (sp49)) :=
  propLogic35 _ _ _ fact1006 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1139 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1507 fact1008 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1140 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic35 _ _ _ fact1013 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1141 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic35 _ _ _ fact1016 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1142 : ¬(Finite (sp49)) :=
  propLogic35 _ _ _ fact1018 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1143 : ¬(Countable (sp49)) :=
  propLogic30 _ _ _ Shared00.fact1509 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1144 : ¬(FirstCountableTopology (sp49)) :=
  propLogic35 _ _ _ fact986 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1145 : ¬(SecondCountableTopology (sp49)) :=
  propLogic35 _ _ _ fact993 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1146 : BaireSpace (sp49) :=
  propLogic53 _ _ _ Shared00.fact1504 fact1023 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1147 : T0Space (sp49) :=
  propLogic53 _ _ _ Shared00.fact1513 fact1025 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp67)))
private theorem fact1148 : TopologyByExample.TDSpace (sp6) :=
  propLogic54 _ _ _ Shared03.fact378 Shared01.fact724 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1149 : ¬(T1Space (sp6)) :=
  propLogic38 _ _ _ Shared01.fact726 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1150 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1151 : ¬(T2Space (sp6)) :=
  propLogic40 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1152 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact714 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1153 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact728 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1154 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact722 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1155 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic40 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1156 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic40 _ _ _ fact529 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1157 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic40 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1158 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic40 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1159 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic40 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1160 : CompactSpace (sp6) :=
  propLogic54 _ _ _ Shared03.fact359 Shared02.fact1215 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1161 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic40 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1162 : ¬(PrespectralSpace (sp6)) :=
  propLogic40 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1163 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic38 _ _ _ Shared02.fact1213 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic40 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1166 : ¬(Finite (sp6)) :=
  propLogic40 _ _ _ fact553 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1167 : Countable (sp6) :=
  propLogic54 _ _ _ Shared03.fact367 Shared01.fact713 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1168 : ¬(FirstCountableTopology (sp6)) :=
  propLogic40 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1169 : ¬(SecondCountableTopology (sp6)) :=
  propLogic40 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1170 : BaireSpace (sp6) :=
  propLogic54 _ _ _ Shared03.fact356 Shared01.fact705 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1171 : T0Space (sp6) :=
  propLogic54 _ _ _ Shared03.fact380 Shared02.fact1233 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1172 : TopologyByExample.TDSpace (sp11) :=
  propLogic34 _ _ fact389 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1173 : Nonempty (sp34) := by
  have h2428 : Nonempty (OnePoint ℚ) := condition109
  let : Nonempty (OnePoint ℚ) := h2428
  have h2427 : Nonempty (sp34) := inferInstance
  exact h2427
private theorem fact1174 : ¬(T1Space (sp11)) :=
  have _h2429 : Nonempty (sp34) := condition1173
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1175 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2432 : Nonempty (sp34) := condition1173
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1176 : ¬(T2Space (sp11)) :=
  have _h2435 : Nonempty (sp34) := condition1173
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1177 : TopologyByExample.DSpace (sp11) :=
  propLogic34 _ _ fact393 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1178 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic32 _ _ fact394 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1179 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic32 _ _ fact395 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1180 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic29 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1181 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic37 _ _ _ fact397 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1182 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic32 _ _ fact398 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1183 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic32 _ _ fact399 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1184 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic32 _ _ fact400 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1185 : CompactSpace (sp11) :=
  propLogic34 _ _ fact401 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1186 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic32 _ _ fact402 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1187 : ¬(PrespectralSpace (sp11)) :=
  propLogic32 _ _ fact403 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1188 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic32 _ _ fact404 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1189 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic32 _ _ fact405 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1190 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2464 : Nonempty (sp34) := condition1173
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1191 : ¬(Finite (sp11)) :=
  propLogic32 _ _ fact407 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1192 : Countable (sp11) :=
  propLogic34 _ _ fact408 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1193 : ¬(FirstCountableTopology (sp11)) :=
  propLogic32 _ _ fact409 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1194 : ¬(SecondCountableTopology (sp11)) :=
  propLogic32 _ _ fact410 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1195 : BaireSpace (sp11) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1196 : T0Space (sp11) :=
  propLogic34 _ _ fact412 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1197 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1198 : ¬(T1Space (sp10)) :=
  propLogic28 _ _ _ Shared03.fact327 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1199 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact325 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1200 : ¬(T2Space (sp10)) :=
  propLogic28 _ _ _ Shared03.fact328 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1201 : TopologyByExample.DSpace (sp10) :=
  propLogic33 _ _ _ Shared03.fact316 fact832 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1202 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic8 _ _ _ Shared03.fact382 Shared03.fact1006 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1203 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic33 _ _ _ Shared03.fact318 fact1202 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1204 : TopologyByExample.SoberSpace (sp32) :=
  propLogic8 _ _ _ Shared03.fact377 Shared03.fact1005 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1205 : TopologyByExample.SoberSpace (sp10) :=
  propLogic33 _ _ _ Shared03.fact317 fact1204 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1206 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic28 _ _ _ Shared03.fact315 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1207 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  have _h2500 : Nonempty (sp69) := condition827
  have _h2501 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic36 _ _ _ _ _ fact529 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1208 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic31 _ _ _ fact1207 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1209 : ¬(TopologyByExample.BSpace (sp32)) :=
  have _h2506 : Nonempty (sp69) := condition827
  have _h2507 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact532 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1210 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ _ fact1209 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1211 : ¬(TopologyByExample.CSpace (sp32)) :=
  have _h2512 : Nonempty (sp69) := condition827
  have _h2513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact531 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1212 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ _ fact1211 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1213 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic31 _ _ _ fact840 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1214 : CompactSpace (sp10) :=
  propLogic33 _ _ _ Shared03.fact71 fact842 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1215 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ _ fact844 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1216 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ _ fact846 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1217 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ _ fact848 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1218 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ _ fact850 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1219 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact330 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1220 : ¬(Finite (sp10)) :=
  propLogic28 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1221 : Countable (sp32) :=
  propLogic8 _ _ _ Shared03.fact367 Shared03.fact1026 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1222 : Countable (sp10) :=
  propLogic33 _ _ _ Shared03.fact93 fact1221 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1223 : ¬(FirstCountableTopology (sp32)) :=
  have _h2538 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic14 _ _ Shared03.fact373 («conditional_rule.product-first-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1224 : ¬(FirstCountableTopology (sp10)) :=
  propLogic31 _ _ _ fact1223 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1225 : ¬(SecondCountableTopology (sp32)) :=
  have _h2543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic14 _ _ Shared03.fact376 («conditional_rule.product-second-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1226 : ¬(SecondCountableTopology (sp10)) :=
  propLogic31 _ _ _ fact1225 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1227 : BaireSpace (sp10) :=
  propLogic33 _ _ _ Shared03.fact319 fact857 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1228 : T0Space (sp10) :=
  propLogic33 _ _ _ Shared03.fact135 fact859 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact1229 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2551 : Nonempty (sp69) := condition827
  have _h2552 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic92 _ _ _ Shared02.fact371 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1230 : ¬(T2Space (sp32)) :=
  have _h2555 : Nonempty (sp69) := condition827
  have _h2556 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact378 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1231 : ¬(AlexandrovDiscrete (sp32)) :=
  have _h2559 : Nonempty (sp69) := condition827
  have _h2560 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic30 _ _ _ fact527 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1232 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2563 : Nonempty (sp69) := condition827
  have _h2564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact381 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1233 : ¬(Finite (sp32)) :=
  have _h2567 : Nonempty (sp69) := condition827
  have _h2568 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition448
  propLogic35 _ _ _ Shared02.fact369 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1234 : TopologyByExample.TDSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact378 Shared02.fact808 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1235 : T1Space (sp41) :=
  propLogic53 _ _ _ Shared03.fact368 Shared02.fact795 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1236 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact374 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1237 : ¬(T2Space (sp41)) :=
  propLogic30 _ _ _ Shared03.fact381 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1238 : TopologyByExample.DSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact369 Shared02.fact796 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1239 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact382 Shared02.fact836 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1240 : TopologyByExample.SoberSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact377 Shared02.fact828 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1241 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic30 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1242 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic30 _ _ _ fact529 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1243 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic30 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1244 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic30 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1245 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic30 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1246 : CompactSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact359 Shared02.fact784 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1247 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic30 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1248 : ¬(PrespectralSpace (sp41)) :=
  propLogic30 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1249 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic35 _ _ _ Shared02.fact782 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1250 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic30 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1251 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1252 : ¬(Finite (sp41)) :=
  propLogic30 _ _ _ fact553 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1253 : Countable (sp41) :=
  propLogic53 _ _ _ Shared03.fact367 Shared02.fact793 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1254 : ¬(FirstCountableTopology (sp41)) :=
  propLogic30 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1255 : ¬(SecondCountableTopology (sp41)) :=
  propLogic30 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1256 : BaireSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact356 Shared02.fact1382 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1257 : T0Space (sp41) :=
  propLogic53 _ _ _ Shared03.fact380 Shared02.fact810 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1258 : TopologyByExample.TDSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact424 fact966 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1259 : T1Space (sp44) :=
  propLogic54 _ _ _ Shared01.fact420 fact965 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1260 : TopologyByExample.KCSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact412 fact969 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1261 : ¬(T2Space (sp44)) :=
  propLogic38 _ _ _ fact976 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1262 : TopologyByExample.DSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact421 fact978 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1263 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact427 fact982 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1264 : TopologyByExample.SoberSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact417 fact984 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic40 _ _ _ Shared01.fact404 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact425 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact407 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1269 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact418 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1270 : ¬(CompactSpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1271 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact403 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1272 : ¬(PrespectralSpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact416 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact413 fact1008 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic40 _ _ _ Shared01.fact423 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic38 _ _ _ fact1016 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1276 : ¬(Finite (sp44)) :=
  propLogic40 _ _ _ Shared01.fact422 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1277 : Countable (sp44) :=
  propLogic54 _ _ _ Shared01.fact419 fact991 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1278 : ¬(FirstCountableTopology (sp44)) :=
  propLogic38 _ _ _ fact986 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1279 : ¬(SecondCountableTopology (sp44)) :=
  propLogic38 _ _ _ fact993 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1280 : BaireSpace (sp44) :=
  propLogic54 _ _ _ Shared01.fact409 fact1023 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1281 : T0Space (sp44) :=
  propLogic54 _ _ _ Shared01.fact426 fact1025 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp67)))
private theorem fact1282 : TopologyByExample.TDSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact378 Shared03.fact731 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1283 : ¬(T1Space (sp40)) :=
  propLogic35 _ _ _ Shared03.fact734 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1035 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1285 : ¬(T2Space (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1054 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1286 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact718 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact728 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact729 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic30 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic30 _ _ _ fact529 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic30 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic30 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic30 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1294 : CompactSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact359 Shared02.fact1352 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic30 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1296 : ¬(PrespectralSpace (sp40)) :=
  propLogic30 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact358 Shared02.fact1321 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic30 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1058 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1300 : ¬(Finite (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1030 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1301 : Countable (sp40) :=
  propLogic53 _ _ _ Shared03.fact367 Shared03.fact724 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1302 : ¬(FirstCountableTopology (sp40)) :=
  propLogic30 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1303 : ¬(SecondCountableTopology (sp40)) :=
  propLogic30 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1304 : BaireSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact356 Shared03.fact714 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1305 : T0Space (sp40) :=
  propLogic53 _ _ _ Shared03.fact380 Shared03.fact727 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1306 : TopologyByExample.TDSpace (sp46) :=
  propLogic34 _ _ fact608 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1307 : ¬(T1Space (sp46)) :=
  have _h2717 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1308 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2720 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1309 : ¬(T2Space (sp46)) :=
  have _h2723 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1310 : TopologyByExample.DSpace (sp46) :=
  propLogic34 _ _ fact614 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1311 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic32 _ _ fact616 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1312 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic32 _ _ fact618 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1313 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic29 _ _ fact620 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1314 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic37 _ _ _ fact622 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1315 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic32 _ _ fact624 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1316 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic32 _ _ fact626 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1317 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic32 _ _ fact628 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1318 : CompactSpace (sp46) :=
  propLogic34 _ _ fact655 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1319 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic32 _ _ fact631 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1320 : ¬(PrespectralSpace (sp46)) :=
  propLogic32 _ _ fact633 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1321 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic34 _ _ fact635 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1322 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic32 _ _ fact637 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1323 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2752 : Nonempty (sp70) := condition610
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1324 : ¬(Finite (sp46)) :=
  propLogic32 _ _ fact640 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1325 : Countable (sp46) :=
  propLogic34 _ _ fact642 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1326 : ¬(FirstCountableTopology (sp46)) :=
  propLogic32 _ _ fact644 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1327 : ¬(SecondCountableTopology (sp46)) :=
  propLogic32 _ _ fact646 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1328 : BaireSpace (sp46) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1329 : T0Space (sp46) :=
  propLogic34 _ _ fact650 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1330 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic40 _ _ _ Shared03.fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1331 : ¬(T1Space (sp42)) :=
  propLogic40 _ _ _ Shared03.fact327 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic40 _ _ _ Shared03.fact325 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1333 : ¬(T2Space (sp42)) :=
  propLogic40 _ _ _ Shared03.fact328 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1334 : TopologyByExample.DSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact316 Shared03.fact369 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1335 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact318 Shared03.fact382 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1336 : TopologyByExample.SoberSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact317 Shared03.fact377 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1337 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic40 _ _ _ Shared03.fact315 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1338 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic38 _ _ _ fact529 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic38 _ _ _ fact532 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1340 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic38 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1341 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic38 _ _ _ fact538 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1342 : CompactSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact71 Shared03.fact359 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1343 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic38 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1344 : ¬(PrespectralSpace (sp42)) :=
  propLogic38 _ _ _ fact543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1345 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact320 Shared03.fact358 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic38 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic40 _ _ _ Shared03.fact330 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1348 : ¬(Finite (sp42)) :=
  propLogic40 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1349 : Countable (sp42) :=
  propLogic54 _ _ _ Shared03.fact93 Shared03.fact367 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1350 : ¬(FirstCountableTopology (sp42)) :=
  propLogic38 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1351 : ¬(SecondCountableTopology (sp42)) :=
  propLogic38 _ _ _ Shared03.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1352 : BaireSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact319 Shared03.fact356 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1353 : T0Space (sp42) :=
  propLogic54 _ _ _ Shared03.fact135 Shared03.fact380 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact1354 : TopologyByExample.TDSpace (sp18) :=
  propLogic33 _ _ _ Shared03.fact1184 Shared02.fact592 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1355 : ¬(T1Space (sp18)) :=
  propLogic31 _ _ _ Shared02.fact594 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic31 _ _ _ Shared02.fact584 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1357 : ¬(T2Space (sp18)) :=
  propLogic31 _ _ _ Shared02.fact596 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1358 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic31 _ _ _ Shared02.fact577 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1359 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ _ Shared02.fact597 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1360 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ _ Shared02.fact591 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1361 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1135 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1362 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1178 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1363 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1364 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1147 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1365 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic33 _ _ _ Shared03.fact1158 Shared02.fact574 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1366 : ¬(CompactSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1367 : LocallyCompactSpace (sp18) :=
  propLogic33 _ _ _ Shared01.fact659 Shared02.fact585 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1368 : ¬(PrespectralSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1369 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic31 _ _ _ Shared02.fact570 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1370 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1371 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic28 _ _ _ Shared01.fact672 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1372 : ¬(Finite (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1170 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1373 : ¬(Countable (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1163 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1374 : FirstCountableTopology (sp18) :=
  propLogic33 _ _ _ Shared01.fact658 Shared02.fact582 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1375 : ¬(SecondCountableTopology (sp18)) :=
  propLogic31 _ _ _ Shared02.fact590 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1376 : BaireSpace (sp18) :=
  propLogic33 _ _ _ Shared01.fact638 Shared02.fact568 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1377 : T0Space (sp18) :=
  propLogic33 _ _ _ Shared03.fact1188 Shared02.fact593 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1378 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic38 _ _ _ Shared03.fact807 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1379 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ _ fact1378 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1380 : ¬(T1Space (sp8)) :=
  propLogic40 _ _ _ Shared02.fact436 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1381 : ¬(T1Space (sp2)) :=
  propLogic31 _ _ _ fact1380 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1382 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic40 _ _ _ Shared02.fact430 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic31 _ _ _ fact1382 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1384 : ¬(T2Space (sp8)) :=
  propLogic40 _ _ _ Shared02.fact437 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1385 : ¬(T2Space (sp2)) :=
  propLogic31 _ _ _ fact1384 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1386 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic38 _ _ _ Shared03.fact782 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic31 _ _ _ fact1386 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1388 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic38 _ _ _ Shared03.fact785 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1389 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ _ fact1388 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1390 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic28 _ _ _ Shared03.fact1093 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1391 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact425 Shared03.fact798 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1392 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic33 _ _ _ Shared03.fact1107 fact1391 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1393 : LocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact424 Shared03.fact802 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1394 : LocallyCompactSpace (sp2) :=
  propLogic33 _ _ _ Shared03.fact1106 fact1393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1395 : ¬(PrespectralSpace (sp8)) :=
  propLogic38 _ _ _ Shared03.fact796 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1396 : ¬(PrespectralSpace (sp2)) :=
  propLogic31 _ _ _ fact1395 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1397 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic38 _ _ _ Shared03.fact803 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1398 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ _ fact1397 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1399 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic40 _ _ _ Shared02.fact439 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1400 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic31 _ _ _ fact1399 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1401 : ¬(Finite (sp8)) :=
  propLogic40 _ _ _ Shared02.fact428 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1402 : ¬(Finite (sp2)) :=
  propLogic31 _ _ _ fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1403 : ¬(Countable (sp8)) :=
  propLogic40 _ _ _ Shared03.fact1340 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1404 : ¬(Countable (sp2)) :=
  propLogic31 _ _ _ fact1403 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp8)))
private theorem fact1405 : TopologyByExample.CSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact419 Shared03.fact792 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1406 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic38 _ _ _ Shared00.fact1462 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1407 : ¬(T1Space (sp9)) :=
  propLogic40 _ _ _ Shared03.fact559 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact551 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1409 : ¬(T2Space (sp9)) :=
  propLogic40 _ _ _ Shared03.fact560 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1410 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact1329 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1411 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact1350 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1412 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic38 _ _ _ Shared03.fact1346 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1413 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic38 _ _ _ Shared00.fact1426 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1414 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact555 Shared03.fact1337 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1415 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic38 _ _ _ Shared00.fact1427 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1416 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic38 _ _ _ Shared00.fact1430 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1417 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact80 Shared00.fact1441 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1418 : CompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact69 Shared03.fact1326 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1419 : LocallyCompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact79 Shared00.fact1452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1420 : PrespectralSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact545 Shared00.fact1437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1421 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact63 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact116 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1423 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic40 _ _ _ Shared03.fact562 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1424 : ¬(Finite (sp9)) :=
  propLogic40 _ _ _ Shared03.fact548 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1425 : ¬(Countable (sp9)) :=
  propLogic38 _ _ _ Shared00.fact1443 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1426 : FirstCountableTopology (sp9) :=
  propLogic54 _ _ _ Shared03.fact549 Shared03.fact1333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1427 : ¬(SecondCountableTopology (sp9)) :=
  propLogic38 _ _ _ Shared03.fact1342 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1428 : BaireSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact543 Shared03.fact1318 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1429 : T0Space (sp9) :=
  propLogic54 _ _ _ Shared03.fact134 Shared03.fact1348 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1430 : TopologyByExample.TDSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact1184 Shared02.fact219 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1431 : ¬(T1Space (sp52)) :=
  propLogic38 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1432 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact594 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1433 : ¬(T2Space (sp52)) :=
  propLogic38 _ _ _ Shared03.fact606 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1434 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact585 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1435 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1436 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact600 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1437 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic40 _ _ _ Shared03.fact1135 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1438 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact587 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1439 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1440 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact1147 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1441 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared03.fact580 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1442 : ¬(CompactSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact1151 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1443 : LocallyCompactSpace (sp52) :=
  propLogic54 _ _ _ Shared01.fact659 Shared03.fact579 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1444 : ¬(PrespectralSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact1153 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1445 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic54 _ _ _ Shared01.fact644 Shared02.fact198 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1446 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact1175 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1447 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact614 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1448 : ¬(Finite (sp52)) :=
  propLogic38 _ _ _ Shared03.fact588 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1449 : ¬(Countable (sp52)) :=
  propLogic38 _ _ _ Shared03.fact583 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1450 : FirstCountableTopology (sp52) :=
  propLogic54 _ _ _ Shared01.fact658 Shared03.fact590 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1451 : ¬(SecondCountableTopology (sp52)) :=
  propLogic38 _ _ _ Shared03.fact598 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1452 : BaireSpace (sp52) :=
  propLogic54 _ _ _ Shared01.fact638 Shared03.fact568 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1453 : T0Space (sp52) :=
  propLogic54 _ _ _ Shared03.fact1188 Shared03.fact592 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1454 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1462 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1455 : ¬(T1Space (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1465 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1451 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1457 : ¬(T2Space (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1467 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1458 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1426 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1459 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1427 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1460 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1430 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1461 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic33 _ _ _ Shared03.fact797 Shared00.fact1441 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1462 : LocallyCompactSpace (sp4) :=
  propLogic33 _ _ _ Shared03.fact787 Shared00.fact1452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1463 : ¬(PrespectralSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact783 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1464 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact1355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1471 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1466 : ¬(Finite (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1447 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1467 : ¬(Countable (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1443 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
private theorem fact1468 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic40 _ _ _ Shared03.fact806 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1469 : ¬(T1Space (sp27)) :=
  propLogic38 _ _ _ Shared02.fact436 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1470 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic38 _ _ _ Shared02.fact430 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1471 : ¬(T2Space (sp27)) :=
  propLogic38 _ _ _ Shared02.fact437 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1472 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic38 _ _ _ Shared03.fact1328 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1473 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic38 _ _ _ Shared03.fact1344 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1474 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic38 _ _ _ Shared03.fact1345 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1475 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic40 _ _ _ Shared03.fact780 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1476 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact1335 Shared03.fact1336 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1477 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic40 _ _ _ Shared03.fact784 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1478 : TopologyByExample.CSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact786 Shared02.fact419 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1479 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact797 Shared02.fact425 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1480 : CompactSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact794 Shared03.fact1325 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1481 : LocallyCompactSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact787 Shared02.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1482 : ¬(PrespectralSpace (sp27)) :=
  propLogic40 _ _ _ Shared03.fact783 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact1320 Shared03.fact1322 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1484 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic40 _ _ _ Shared03.fact1355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic38 _ _ _ Shared02.fact439 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1486 : ¬(Finite (sp27)) :=
  propLogic38 _ _ _ Shared02.fact428 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1487 : ¬(Countable (sp27)) :=
  propLogic38 _ _ _ Shared03.fact1340 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1488 : FirstCountableTopology (sp27) :=
  propLogic54 _ _ _ Shared03.fact800 Shared03.fact1332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1489 : ¬(SecondCountableTopology (sp27)) :=
  propLogic38 _ _ _ Shared03.fact1341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1490 : BaireSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact1316 Shared03.fact1317 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1491 : T0Space (sp27) :=
  propLogic54 _ _ _ Shared03.fact777 Shared03.fact1339 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1492 : TopologyByExample.ScatteredSpace (sp54) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1493 : T0Space (sp54) :=
  propLogic3 _ _ fact1492 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp54)))
private theorem fact1494 : AlexandrovDiscrete (sp54) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1495 : TopologyByExample.TDSpace (sp54) :=
  propLogic47 _ _ _ fact1493 fact1494 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp54)))
private theorem fact1496 : PreirreducibleSpace (sp54) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1497 : ∀ S : Set (Set (sp54)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact1496 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp54)))
private theorem fact1498 : ¬(Countable (sp54)) :=
  have h3102 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3102
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3102
    exact (not_countable))
private theorem fact1499 : ¬(DiscreteTopology (sp54)) :=
  propLogic52 _ _ _ fact1497 fact1498 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp54)) (h1 := h1))
private theorem fact1500 : ¬(T1Space (sp54)) :=
  propLogic26 _ _ _ fact1494 fact1499 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp54)))
private theorem fact1501 : FirstCountableTopology (sp54) :=
  propLogic3 _ _ fact1494 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp54)))
private theorem fact1502 : ¬(Finite (sp54)) :=
  have h3112 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3112
  have h3113 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3112
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3113
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3112
    let h_infinite := h3113
    exact (Infinite.not_finite))
private theorem fact1503 : ¬(Subsingleton (sp54)) :=
  propLogic2 _ _ fact1502 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp54)))
private theorem fact1504 : ¬(T2Space (sp54)) :=
  propLogic26 _ _ _ fact1496 fact1503 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp54)))
private theorem fact1505 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp54)) :=
  propLogic26 _ _ _ fact1501 fact1504 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp54)))
private theorem fact1506 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic1 _ _ fact1505 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp54)))
private theorem fact1507 : TopologyByExample.DSpace (sp54) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1508 : TopologyByExample.SoberSpace (sp54) :=
  propLogic12 _ _ _ fact1492 fact1493 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (sp54)))
private theorem fact1509 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic3 _ _ fact1508 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1510 : TopologyByExample.BSpace (sp54) :=
  propLogic3 _ _ fact1494 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp54)))
private theorem fact1511 : TopologyByExample.CSpace (sp54) :=
  propLogic3 _ _ fact1510 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp54)))
private theorem fact1512 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic20 _ _ _ fact1511 fact1507 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp54)))
private theorem fact1513 : LocallyCompactSpace (sp54) :=
  propLogic3 _ _ fact1494 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp54)))
private theorem fact1514 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic0 _ _ fact1513 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp54)))
private theorem fact1515 : ¬(LindelofSpace (sp54)) :=
  have h3135 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3135
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3135
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1516 : ¬(SigmaCompactSpace (sp54)) :=
  propLogic2 _ _ fact1515 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp54)))
private theorem fact1517 : ¬(CompactSpace (sp54)) :=
  propLogic1 _ _ fact1516 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp54)))
private theorem fact1518 : PrespectralSpace (sp54) :=
  propLogic3 _ _ fact1510 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp54)))
private theorem fact1519 : TopologyByExample.CoherentSpace (sp54) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1520 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic129 _ _ _ _ fact1494 fact1507 fact1502 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp54)))
private theorem fact1521 : LocallyConnectedSpace (sp54) :=
  propLogic3 _ _ fact1496 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp54)))
private theorem fact1522 : ¬(TopologyByExample.CountablyMetacompactSpace (sp54)) :=
  have h3148 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3148
  have h3149 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3148
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3149
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3148
    let h_infinite := h3149
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1523 : ¬(TopologyByExample.CountablyParacompactSpace (sp54)) :=
  propLogic2 _ _ fact1522 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp54)))
private theorem fact1524 : ¬(PerfectlyNormalSpace (sp54)) :=
  propLogic2 _ _ fact1523 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp54)))
private theorem fact1525 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic26 _ _ _ fact1521 fact1524 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp54)))
private theorem fact1526 : ¬(SecondCountableTopology (sp54)) :=
  propLogic2 _ _ fact1515 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp54)))
private theorem fact1527 : BaireSpace (sp54) :=
  propLogic0 _ _ fact1492 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp54)))
private theorem fact1528 : TopologyByExample.TDSpace (sp15) :=
  propLogic34 _ _ fact777 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1529 : Nonempty (sp43) := by
  have h3161 : Nonempty (ℝ × ℝ) := condition340
  let : Nonempty (ℝ × ℝ) := h3161
  have h3160 : Nonempty (sp43) := inferInstance
  exact h3160
private theorem fact1530 : ¬(T1Space (sp15)) :=
  have _h3162 : Nonempty (sp43) := condition1529
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1531 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3165 : Nonempty (sp43) := condition1529
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1532 : ¬(T2Space (sp15)) :=
  have _h3168 : Nonempty (sp43) := condition1529
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1533 : TopologyByExample.DSpace (sp15) :=
  propLogic34 _ _ fact781 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1534 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic32 _ _ fact782 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1535 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic32 _ _ fact783 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1536 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic29 _ _ fact784 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1537 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic37 _ _ _ fact785 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1538 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic32 _ _ fact786 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1539 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic32 _ _ fact787 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1540 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic34 _ _ fact788 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1541 : ¬(CompactSpace (sp15)) :=
  propLogic32 _ _ fact789 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1542 : LocallyCompactSpace (sp15) :=
  propLogic34 _ _ fact790 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1543 : ¬(PrespectralSpace (sp15)) :=
  propLogic32 _ _ fact791 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1544 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic32 _ _ fact792 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1545 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic32 _ _ fact793 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1546 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3197 : Nonempty (sp43) := condition1529
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1547 : ¬(Finite (sp15)) :=
  propLogic32 _ _ fact795 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1548 : ¬(Countable (sp15)) :=
  propLogic32 _ _ fact796 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1549 : FirstCountableTopology (sp15) :=
  propLogic34 _ _ fact797 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1550 : SecondCountableTopology (sp15) :=
  propLogic34 _ _ fact798 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1551 : BaireSpace (sp15) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1552 : T0Space (sp15) :=
  propLogic34 _ _ fact800 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1553 : TopologyByExample.TDSpace (sp66) :=
  propLogic17 _ _ Shared03.fact1184 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1554 : ¬(T1Space (sp66)) :=
  have _h3214 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1555 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3217 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1556 : ¬(T2Space (sp66)) :=
  have _h3220 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1557 : TopologyByExample.DSpace (sp66) :=
  propLogic17 _ _ Shared03.fact1166 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1558 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic17 _ _ Shared01.fact671 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1559 : TopologyByExample.SoberSpace (sp66) :=
  propLogic17 _ _ Shared01.fact666 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1560 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic14 _ _ Shared03.fact1135 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1561 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic107 _ _ _ Shared03.fact1178 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1562 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact1143 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1563 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact1147 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1564 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic17 _ _ Shared03.fact1158 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1565 : ¬(CompactSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact1151 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1566 : LocallyCompactSpace (sp66) :=
  propLogic17 _ _ Shared01.fact659 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1567 : ¬(PrespectralSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact1153 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1568 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic17 _ _ Shared01.fact644 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact1175 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3249 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1571 : ¬(Finite (sp66)) :=
  propLogic15 _ _ Shared03.fact1170 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1572 : ¬(Countable (sp66)) :=
  propLogic15 _ _ Shared03.fact1163 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1573 : FirstCountableTopology (sp66) :=
  propLogic17 _ _ Shared01.fact658 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1574 : SecondCountableTopology (sp66) :=
  propLogic17 _ _ Shared01.fact664 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1575 : BaireSpace (sp66) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1576 : T0Space (sp66) :=
  propLogic17 _ _ Shared03.fact1188 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1577 : TopologyByExample.TDSpace (sp68) :=
  propLogic17 _ _ Shared03.fact1184 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1578 : ¬(T1Space (sp68)) :=
  have _h3266 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1579 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h3269 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1580 : ¬(T2Space (sp68)) :=
  have _h3272 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1581 : TopologyByExample.DSpace (sp68) :=
  propLogic17 _ _ Shared03.fact1166 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1582 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic17 _ _ Shared01.fact671 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1583 : TopologyByExample.SoberSpace (sp68) :=
  propLogic17 _ _ Shared01.fact666 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1584 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic15 _ _ Shared03.fact1135 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1585 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic15 _ _ Shared03.fact1178 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1586 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic15 _ _ Shared03.fact1143 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1587 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic15 _ _ Shared03.fact1147 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1588 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic17 _ _ Shared03.fact1158 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1589 : CompactSpace (sp68) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1590 : LocallyCompactSpace (sp68) :=
  propLogic17 _ _ Shared01.fact659 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1591 : ¬(PrespectralSpace (sp68)) :=
  propLogic15 _ _ Shared03.fact1153 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1592 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic17 _ _ Shared01.fact644 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1593 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic15 _ _ Shared03.fact1175 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h3301 : Nonempty (ℝ × ℝ) := condition340
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1595 : ¬(Finite (sp68)) :=
  propLogic15 _ _ Shared03.fact1170 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1596 : ¬(Countable (sp68)) :=
  propLogic15 _ _ Shared03.fact1163 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1597 : FirstCountableTopology (sp68) :=
  propLogic17 _ _ Shared01.fact658 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1598 : SecondCountableTopology (sp68) :=
  propLogic17 _ _ Shared01.fact664 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1599 : BaireSpace (sp68) :=
  propLogic17 _ _ Shared01.fact638 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1600 : T0Space (sp68) :=
  propLogic17 _ _ Shared03.fact1188 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1601 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic35 _ _ _ Shared01.fact1124 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1602 : ¬(T1Space (sp16)) :=
  propLogic30 _ _ _ fact1601 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1603 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1604 : ¬(T2Space (sp16)) :=
  propLogic35 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1605 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1606 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1607 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic35 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1608 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1609 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1610 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1611 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic130 _ _ _ Shared01.fact269 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1612 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ fact1611 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1613 : ¬(CompactSpace (sp16)) :=
  propLogic30 _ _ _ fact1612 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1614 : TopologyByExample.SoberSpace (OnePoint ℕ) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared03.fact1275 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1615 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic47 _ _ _ fact1614 Shared03.fact1281 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1616 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic91 _ _ _ fact1615 Shared03.fact1279 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1617 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1616 Shared03.fact1284 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1618 : LocallyCompactSpace (sp16) :=
  propLogic53 _ _ _ fact1617 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1619 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic35 _ _ _ Shared03.fact1296 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1620 : ¬(PrespectralSpace (sp16)) :=
  propLogic30 _ _ _ fact1619 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1621 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic103 _ _ _ _ _ _ _ _ _ _ Shared03.fact1275 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1622 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic91 _ _ _ fact1621 Shared01.fact267 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1623 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1622 Shared01.fact6 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1624 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic53 _ _ _ fact1623 Shared03.fact6 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1625 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic130 _ _ _ Shared01.fact281 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic30 _ _ _ fact1625 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1627 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic30 _ _ _ fact1626 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1628 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1629 : ¬(Finite (sp16)) :=
  propLogic35 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1630 : ¬(FirstCountableTopology (sp16)) :=
  propLogic35 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1631 : ¬(SecondCountableTopology (sp16)) :=
  propLogic35 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1632 : ¬(BaireSpace (sp16)) :=
  propLogic35 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1633 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact1304 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1634 : ¬(T1Space (sp39)) :=
  propLogic30 _ _ _ fact1601 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1635 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic35 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1636 : ¬(T2Space (sp39)) :=
  propLogic35 _ _ _ Shared02.fact260 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1637 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact1299 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1638 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1639 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact418 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1640 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic35 _ _ _ Shared03.fact413 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1641 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact449 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1642 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1643 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact419 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1644 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic53 _ _ _ Shared03.fact1286 Shared03.fact435 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1645 : ¬(CompactSpace (sp39)) :=
  propLogic30 _ _ _ fact1612 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1646 : LocallyCompactSpace (sp39) :=
  propLogic53 _ _ _ fact1617 Shared03.fact434 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1647 : ¬(PrespectralSpace (sp39)) :=
  propLogic30 _ _ _ fact1619 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic53 _ _ _ fact1623 Shared03.fact430 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1649 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic30 _ _ _ fact1626 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1650 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic35 _ _ _ Shared02.fact262 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1651 : ¬(Finite (sp39)) :=
  propLogic35 _ _ _ Shared03.fact441 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1652 : Countable (sp39) :=
  propLogic53 _ _ _ Shared03.fact1293 Shared03.fact422 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1653 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3424 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3423 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic111 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact1289 Shared03.fact1273 h3424
    exact h3423
private theorem fact1654 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 _ _ Shared01.fact276 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1655 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3427 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3422 : FirstCountableTopology (OnePoint ℕ) := propLogic47 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1653 fact1654 h3427
    exact h3422
private theorem fact1656 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic91 _ _ _ fact1655 Shared01.fact280 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1657 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1656 Shared01.fact24 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1658 : FirstCountableTopology (sp39) :=
  propLogic53 _ _ _ fact1657 Shared03.fact444 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1659 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic112 _ _ _ _ _ _ _ _ Shared03.fact1273 Shared03.fact1289 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1660 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic3 _ _ fact1659 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1661 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic91 _ _ _ fact1660 Shared01.fact279 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1662 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1661 Shared01.fact23 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1663 : SecondCountableTopology (sp39) :=
  propLogic53 _ _ _ fact1662 Shared03.fact443 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1664 : ¬(BaireSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact426 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1665 : T0Space (sp39) :=
  propLogic53 _ _ _ Shared03.fact1312 Shared03.fact454 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1666 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact36 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1667 : ¬(T1Space (sp26)) :=
  propLogic40 _ _ _ Shared01.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1668 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact27 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1669 : ¬(T2Space (sp26)) :=
  propLogic40 _ _ _ Shared01.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1670 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact18 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1671 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1672 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact34 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1673 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic40 _ _ _ Shared01.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1674 : T1Space (OnePoint ℕ) :=
  propLogic17 _ _ Shared01.fact277 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1675 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact1674 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1676 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic29 _ _ Shared01.fact269 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1677 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic5 _ _ _ fact1674 fact1676 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1678 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic9 _ _ _ fact1675 fact1677 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1679 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ fact1678 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1680 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic38 _ _ _ fact1679 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1681 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1682 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic9 _ _ _ fact1675 fact1677 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1683 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ fact1682 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1684 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic38 _ _ _ fact1683 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1685 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared01.fact14 Shared03.fact1282 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1686 : ¬(CompactSpace (sp26)) :=
  propLogic38 _ _ _ fact1611 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1687 : LocallyCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared01.fact28 fact1616 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1688 : ¬(PrespectralSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact10 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1689 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic54 _ _ _ Shared01.fact7 fact1622 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1690 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1691 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic40 _ _ _ Shared01.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1692 : ¬(Finite (sp26)) :=
  propLogic40 _ _ _ Shared01.fact22 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1693 : Countable (sp26) :=
  propLogic54 _ _ _ Shared01.fact16 Shared03.fact1291 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1694 : FirstCountableTopology (sp26) :=
  propLogic54 _ _ _ Shared01.fact25 fact1656 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1695 : SecondCountableTopology (sp26) :=
  propLogic54 _ _ _ Shared01.fact31 fact1661 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1696 : BaireSpace (OnePoint ℕ) :=
  propLogic22 _ _ Shared01.fact263 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1697 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic91 _ _ _ fact1696 Shared01.fact263 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1698 : BaireSpace (sp26) :=
  propLogic54 _ _ _ Shared01.fact5 fact1697 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1699 : T0Space (sp26) :=
  propLogic54 _ _ _ Shared01.fact37 Shared03.fact1310 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1700 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact36 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1701 : ¬(T1Space (sp33)) :=
  propLogic40 _ _ _ Shared01.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1702 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact27 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1703 : ¬(T2Space (sp33)) :=
  propLogic40 _ _ _ Shared01.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1704 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact18 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1705 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1706 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact34 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1707 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic40 _ _ _ Shared01.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1708 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic38 _ _ _ fact1678 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1709 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1710 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic38 _ _ _ fact1682 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1711 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic54 _ _ _ Shared01.fact14 Shared03.fact1281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1712 : CompactSpace (OnePoint ℕ) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1713 : CompactSpace (sp33) :=
  propLogic54 _ _ _ Shared01.fact9 fact1712 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1714 : LocallyCompactSpace (sp33) :=
  propLogic54 _ _ _ Shared01.fact28 fact1615 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1715 : ¬(PrespectralSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact10 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1716 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic54 _ _ _ Shared01.fact7 fact1621 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1717 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1718 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1719 : ¬(Finite (sp33)) :=
  propLogic40 _ _ _ Shared01.fact22 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1720 : Countable (sp33) :=
  propLogic54 _ _ _ Shared01.fact16 Shared03.fact1290 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1721 : FirstCountableTopology (sp33) :=
  propLogic54 _ _ _ Shared01.fact25 fact1655 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1722 : SecondCountableTopology (sp33) :=
  propLogic54 _ _ _ Shared01.fact31 fact1660 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1723 : BaireSpace (sp33) :=
  propLogic54 _ _ _ Shared01.fact5 fact1696 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1724 : T0Space (sp33) :=
  propLogic54 _ _ _ Shared01.fact37 Shared03.fact1309 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1725 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic35 _ _ _ Shared03.fact551 («conditional_rule.sum-kc-space» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1726 : ¬(T2Space (sp3)) :=
  propLogic35 _ _ _ Shared03.fact560 («conditional_rule.sum-t2» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1727 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic30 _ _ _ fact1605 («conditional_rule.sum-well-filtered» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1728 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic30 _ _ _ fact1606 («conditional_rule.sum-sober» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1729 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic30 _ _ _ fact1607 («conditional_rule.sum-alexandrov» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1730 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic30 _ _ _ fact1608 («conditional_rule.sum-scott» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1731 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic30 _ _ _ fact1609 («conditional_rule.sum-b-space» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1732 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic30 _ _ _ fact1610 («conditional_rule.sum-c-space» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1733 : ¬(CompactSpace (sp3)) :=
  propLogic30 _ _ _ fact1613 («conditional_rule.sum-compact» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1734 : LocallyCompactSpace (sp3) :=
  propLogic53 _ _ _ fact1618 Shared03.fact79 («conditional_rule.sum-locally-compact» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1735 : ¬(PrespectralSpace (sp3)) :=
  propLogic30 _ _ _ fact1620 («conditional_rule.sum-compact-open-basis» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1736 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic35 _ _ _ Shared03.fact63 («conditional_rule.sum-coherent» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1737 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic35 _ _ _ Shared03.fact116 («conditional_rule.sum-noetherian» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1738 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic35 _ _ _ Shared03.fact562 («conditional_rule.sum-zero-dimensional» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1739 : ¬(Finite (sp3)) :=
  propLogic35 _ _ _ Shared03.fact548 («conditional_rule.sum-finite» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1740 : ¬(FirstCountableTopology (sp3)) :=
  propLogic30 _ _ _ fact1630 («conditional_rule.sum-first-countable» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1741 : ¬(SecondCountableTopology (sp3)) :=
  propLogic30 _ _ _ fact1631 («conditional_rule.sum-second-countable» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1742 : ¬(BaireSpace (sp3)) :=
  propLogic30 _ _ _ fact1632 («conditional_rule.sum-baire» (X := (sp16)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1743 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact285 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1744 : ¬(T1Space (sp0)) :=
  propLogic40 _ _ _ Shared00.fact295 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1745 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact259 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1746 : ¬(T2Space (sp0)) :=
  propLogic40 _ _ _ Shared00.fact296 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1747 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact248 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1748 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact300 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1749 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact283 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1750 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic40 _ _ _ Shared00.fact189 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1751 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact272 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1752 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact197 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1753 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact202 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1754 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact235 fact1685 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1755 : ¬(CompactSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact218 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1756 : LocallyCompactSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact263 fact1687 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1757 : ¬(PrespectralSpace (sp0)) :=
  propLogic38 _ _ _ fact1688 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1758 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact212 fact1689 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1759 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact267 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic40 _ _ _ Shared00.fact301 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1761 : ¬(Finite (sp0)) :=
  propLogic40 _ _ _ Shared00.fact251 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1762 : Countable (sp0) :=
  propLogic54 _ _ _ Shared00.fact243 fact1693 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1763 : ¬(FirstCountableTopology (sp0)) :=
  propLogic40 _ _ _ Shared00.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1764 : ¬(SecondCountableTopology (sp0)) :=
  propLogic40 _ _ _ Shared00.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1765 : BaireSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact198 fact1698 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1766 : T0Space (sp0) :=
  propLogic54 _ _ _ Shared00.fact294 fact1699 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp26)))
private theorem fact1767 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact125 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1768 : ¬(T1Space (sp1)) :=
  propLogic40 _ _ _ Shared01.fact132 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1769 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact104 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1770 : ¬(T2Space (sp1)) :=
  propLogic40 _ _ _ Shared01.fact133 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1771 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact94 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1772 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1773 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact121 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1774 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic40 _ _ _ Shared01.fact48 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1775 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1776 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact53 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1777 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1778 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact83 fact1711 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1779 : CompactSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact70 fact1713 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1780 : LocallyCompactSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact107 fact1714 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1781 : ¬(PrespectralSpace (sp1)) :=
  propLogic38 _ _ _ fact1715 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1782 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact64 fact1716 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1783 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact110 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1784 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic40 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1785 : ¬(Finite (sp1)) :=
  propLogic40 _ _ _ Shared01.fact98 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1786 : Countable (sp1) :=
  propLogic54 _ _ _ Shared01.fact91 fact1720 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1787 : ¬(FirstCountableTopology (sp1)) :=
  propLogic40 _ _ _ Shared01.fact101 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1788 : ¬(SecondCountableTopology (sp1)) :=
  propLogic40 _ _ _ Shared01.fact117 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1789 : BaireSpace (sp1) :=
  propLogic54 _ _ _ Shared01.fact54 fact1723 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
private theorem fact1790 : T0Space (sp1) :=
  propLogic54 _ _ _ Shared01.fact131 fact1724 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp33)))
-- 10000000000010000000000: sum(opc-rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact0, fact1, fact2, fact4, fact5, fact6, fact7, fact9, fact11, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact26, fact28, fact29, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4097 : Nat).testBit i.val) :=
  Core.mk_realises 4097 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4097 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact33, realises15⟩
-- 10001000000010000000000: sum(opc-rationals, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4113 : Nat).testBit i.val) :=
  Core.mk_realises 4113 (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_true fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4113 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact57, realises17⟩
-- 11001000000010000000000: sum(opc-rationals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4115 : Nat).testBit i.val) :=
  Core.mk_realises 4115 (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4115 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact81, realises18⟩
-- 00001110000010000000000: sum(spec-reals, product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact82, fact83, fact84, fact85, fact86, fact87, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208 : Nat).testBit i.val) :=
  Core.mk_realises 4208 (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_true fact87) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact107, realises21⟩
-- 10001110000010000000000: open-extension(product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact108, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4209 : Nat).testBit i.val) :=
  Core.mk_realises 4209 (dec_true fact108) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_true fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact134, realises22⟩
-- 11001110000010000000000: product(opc-rationals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact748, Shared02.fact752, Shared02.fact741, Shared02.fact753, Shared02.fact737, Shared02.fact755, fact89, Shared02.fact708, Shared02.fact744, Shared02.fact709, Shared02.fact722, Shared02.fact732, Shared02.fact725, Shared02.fact742, Shared02.fact728, Shared02.fact723, Shared02.fact743, Shared02.fact756, Shared02.fact738, Shared02.fact733, Shared02.fact740, Shared02.fact746, Shared02.fact721⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true Shared02.fact748) (dec_true Shared02.fact752) (dec_false Shared02.fact741) (dec_false Shared02.fact753) (dec_true Shared02.fact737) (dec_true Shared02.fact755) (dec_true fact89) (dec_false Shared02.fact708) (dec_false Shared02.fact744) (dec_false Shared02.fact709) (dec_false Shared02.fact722) (dec_false Shared02.fact732) (dec_true Shared02.fact725) (dec_false Shared02.fact742) (dec_false Shared02.fact728) (dec_false Shared02.fact723) (dec_false Shared02.fact743) (dec_false Shared02.fact756) (dec_false Shared02.fact738) (dec_false Shared02.fact733) (dec_false Shared02.fact740) (dec_false Shared02.fact746) (dec_false Shared02.fact721)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact751, realises23⟩
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact1195, Shared03.fact1197, fact135, fact136, Shared03.fact1194, fact137, fact138, fact139, fact140, fact141, fact142, Shared03.fact1193, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true Shared03.fact1195) (dec_false Shared03.fact1197) (dec_false fact135) (dec_false fact136) (dec_true Shared03.fact1194) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true Shared03.fact1193) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact1196, realises30⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact155, fact157, fact159, fact161, fact163, fact165, fact167, fact168, fact169, fact170, fact171, fact173, fact174, fact176, fact177, fact179, fact180, fact181, fact182, fact183, fact185, fact187, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact155) (dec_true fact157) (dec_false fact159) (dec_false fact161) (dec_true fact163) (dec_true fact165) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact173) (dec_false fact174) (dec_false fact176) (dec_false fact177) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact191, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact192, fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact192) (dec_true fact193) (dec_true fact195) (dec_false fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact217, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact241, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact265, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact289, realises83⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact313, realises93⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact337, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact338, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact338) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_true fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact364, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact388, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact412, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact436, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact437, fact438, fact439, fact440, fact442, fact444, fact446, fact447, fact450, fact452, fact454, fact456, fact458, fact460, fact462, fact464, fact466, fact467, fact468, fact470, fact472, fact474, fact476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact442) (dec_true fact444) (dec_true fact446) (dec_false fact447) (dec_false fact450) (dec_false fact452) (dec_false fact454) (dec_false fact456) (dec_true fact458) (dec_false fact460) (dec_false fact462) (dec_false fact464) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact470) (dec_false fact472) (dec_false fact474) (dec_false fact476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact478, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact479, fact480, fact481, fact482, fact441, fact443, fact445, fact483, fact449, fact451, fact453, fact455, fact457, fact459, fact461, fact463, fact465, fact484, fact485, fact469, fact471, fact473, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact441) (dec_true fact443) (dec_true fact445) (dec_false fact483) (dec_false fact449) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_true fact457) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_false fact465) (dec_false fact484) (dec_false fact485) (dec_true fact469) (dec_false fact471) (dec_false fact473) (dec_false fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact477, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_true fact491) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact509, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact154, fact156, fact158, fact160, fact162, fact164, fact166, fact510, fact511, fact512, fact513, fact172, fact514, fact175, fact515, fact178, fact516, fact517, fact518, fact519, fact184, fact186, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact154) (dec_true fact156) (dec_false fact158) (dec_false fact160) (dec_true fact162) (dec_true fact164) (dec_false fact166) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact172) (dec_false fact514) (dec_false fact175) (dec_false fact515) (dec_true fact178) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_false fact184) (dec_false fact186) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact190, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact528, fact530, fact533, fact534, fact539, fact540, fact542, fact544, fact545, fact549, fact550, fact554, fact555, fact556, fact557, fact558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_true fact525) (dec_true fact526) (dec_false fact528) (dec_false fact530) (dec_false fact533) (dec_false fact534) (dec_false fact539) (dec_false fact540) (dec_false fact542) (dec_false fact544) (dec_true fact545) (dec_false fact549) (dec_false fact550) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact559, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact560) (dec_true fact561) (dec_true fact562) (dec_false fact563) (dec_true fact564) (dec_true fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact583, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_true fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact607, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact609, fact611, fact612, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact629, fact630, fact632, fact634, fact636, fact638, fact639, fact641, fact643, fact645, fact647, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact609) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact615) (dec_false fact617) (dec_false fact619) (dec_false fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_false fact629) (dec_true fact630) (dec_false fact632) (dec_false fact634) (dec_true fact636) (dec_false fact638) (dec_false fact639) (dec_false fact641) (dec_true fact643) (dec_false fact645) (dec_false fact647) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact651, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact608, fact652, fact653, fact654, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact628, fact655, fact631, fact633, fact635, fact637, fact656, fact640, fact642, fact644, fact646, fact648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact608) (dec_true fact652) (dec_false fact653) (dec_false fact654) (dec_true fact614) (dec_false fact616) (dec_false fact618) (dec_false fact620) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_false fact628) (dec_true fact655) (dec_false fact631) (dec_false fact633) (dec_true fact635) (dec_false fact637) (dec_false fact656) (dec_false fact640) (dec_true fact642) (dec_false fact644) (dec_false fact646) (dec_false fact648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact650, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact680, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact704, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact728, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared03.fact406, Shared03.fact402, fact194, fact3, Shared03.fact403, Shared03.fact409, fact88, fact8, fact10, fact14, fact13, Shared03.fact400, Shared03.fact395, Shared03.fact396, Shared03.fact397, fact208, fact22, fact25, fact27, fact12, Shared03.fact404, Shared03.fact405, Shared03.fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared03.fact406) (dec_true Shared03.fact402) (dec_true fact194) (dec_false fact3) (dec_true Shared03.fact403) (dec_true Shared03.fact409) (dec_true fact88) (dec_false fact8) (dec_false fact10) (dec_false fact14) (dec_false fact13) (dec_false Shared03.fact400) (dec_true Shared03.fact395) (dec_false Shared03.fact396) (dec_false Shared03.fact397) (dec_true fact208) (dec_false fact22) (dec_false fact25) (dec_false fact27) (dec_true fact12) (dec_false Shared03.fact404) (dec_false Shared03.fact405) (dec_false Shared03.fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared03.fact408, realises192⟩
-- 10000000000101010000100: sum(plane, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness280 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises280 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  Core.mk_realises 1091585 (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact752, realises280⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_false fact774) (dec_false fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact776, realises317⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact777) (dec_true fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_true fact798) (dec_false fact799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact800, realises343⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact824, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact826, fact829, fact830, fact831, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact841, fact843, fact845, fact847, fact849, fact851, fact852, fact853, fact854, fact855, fact856, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact826) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact841) (dec_true fact843) (dec_false fact845) (dec_false fact847) (dec_false fact849) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact860, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact862, fact864, fact865, fact866, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact876, fact878, fact880, fact882, fact884, fact886, fact887, fact888, fact889, fact890, fact891, fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact862) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact876) (dec_true fact878) (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact895, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact896, fact897, fact899, fact901, fact902, fact904, fact906, fact908, fact910, fact912, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact922, fact924, fact926, fact928, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact896) (dec_false fact897) (dec_false fact899) (dec_false fact901) (dec_true fact902) (dec_true fact904) (dec_true fact906) (dec_false fact908) (dec_false fact910) (dec_false fact912) (dec_false fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact922) (dec_false fact924) (dec_false fact926) (dec_false fact928) (dec_false fact930) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact932, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact861, fact863, fact898, fact900, fact867, fact903, fact905, fact907, fact909, fact911, fact913, fact875, fact877, fact879, fact881, fact883, fact885, fact921, fact923, fact925, fact927, fact929, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact861) (dec_true fact863) (dec_false fact898) (dec_false fact900) (dec_true fact867) (dec_true fact903) (dec_true fact905) (dec_false fact907) (dec_false fact909) (dec_false fact911) (dec_false fact913) (dec_false fact875) (dec_true fact877) (dec_false fact879) (dec_false fact881) (dec_false fact883) (dec_false fact885) (dec_false fact921) (dec_false fact923) (dec_false fact925) (dec_false fact927) (dec_false fact929) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact894, realises522⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact933) (dec_true fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact956, realises589⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact967, fact968, fact970, fact977, fact979, fact983, fact985, fact988, fact990, fact996, fact997, fact1002, fact1003, fact1005, fact1007, fact1009, fact1014, fact1017, fact1019, fact1020, fact1021, fact1022, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact967) (dec_true fact968) (dec_true fact970) (dec_false fact977) (dec_true fact979) (dec_true fact983) (dec_true fact985) (dec_false fact988) (dec_false fact990) (dec_false fact996) (dec_false fact997) (dec_false fact1002) (dec_false fact1003) (dec_false fact1005) (dec_false fact1007) (dec_true fact1009) (dec_false fact1014) (dec_false fact1017) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1026, realises590⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1050, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1074, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1098, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_true fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1122, realises604⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1123) (dec_true fact1124) (dec_true fact1125) (dec_false fact1126) (dec_true fact1127) (dec_true fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1147, realises605⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1171, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1172, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1172) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1196, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1197, fact1198, fact1199, fact1200, fact1201, fact1203, fact1205, fact1206, fact1208, fact1210, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1222, fact1224, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_true fact1203) (dec_true fact1205) (dec_false fact1206) (dec_false fact1208) (dec_false fact1210) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1222) (dec_false fact1224) (dec_false fact1226) (dec_true fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1228, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact825, fact828, fact1229, fact1230, fact832, fact1202, fact1204, fact1231, fact1207, fact1209, fact1211, fact840, fact842, fact844, fact846, fact848, fact850, fact1232, fact1233, fact1221, fact1223, fact1225, fact857⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact825) (dec_false fact828) (dec_false fact1229) (dec_false fact1230) (dec_true fact832) (dec_true fact1202) (dec_true fact1204) (dec_false fact1231) (dec_false fact1207) (dec_false fact1209) (dec_false fact1211) (dec_false fact840) (dec_true fact842) (dec_false fact844) (dec_false fact846) (dec_false fact848) (dec_false fact850) (dec_false fact1232) (dec_false fact1233) (dec_true fact1221) (dec_false fact1223) (dec_false fact1225) (dec_true fact857)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact859, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_true fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1257, realises692⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1258) (dec_true fact1259) (dec_true fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1281, realises712⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1305, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1329, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1353, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared03.fact378, Shared03.fact368, Shared03.fact374, Shared03.fact381, Shared03.fact369, Shared03.fact382, Shared03.fact377, fact527, fact529, fact532, fact531, fact538, Shared03.fact359, fact541, fact543, Shared03.fact358, fact548, Shared03.fact383, fact553, Shared03.fact367, Shared03.fact373, Shared03.fact376, Shared03.fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared03.fact378) (dec_true Shared03.fact368) (dec_false Shared03.fact374) (dec_false Shared03.fact381) (dec_true Shared03.fact369) (dec_true Shared03.fact382) (dec_true Shared03.fact377) (dec_false fact527) (dec_false fact529) (dec_false fact532) (dec_false fact531) (dec_false fact538) (dec_true Shared03.fact359) (dec_false fact541) (dec_false fact543) (dec_true Shared03.fact358) (dec_false fact548) (dec_false Shared03.fact383) (dec_false fact553) (dec_true Shared03.fact367) (dec_false Shared03.fact373) (dec_false Shared03.fact376) (dec_true Shared03.fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared03.fact380, realises724⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact966, fact965, fact969, fact976, fact978, fact982, fact984, fact987, fact989, fact995, fact994, fact1001, fact1135, fact1004, fact1006, fact1008, fact1013, fact1016, fact1018, fact991, fact986, fact993, fact1023⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact966) (dec_true fact965) (dec_true fact969) (dec_false fact976) (dec_true fact978) (dec_true fact982) (dec_true fact984) (dec_false fact987) (dec_false fact989) (dec_false fact995) (dec_false fact994) (dec_false fact1001) (dec_true fact1135) (dec_false fact1004) (dec_false fact1006) (dec_true fact1008) (dec_false fact1013) (dec_false fact1016) (dec_false fact1018) (dec_true fact991) (dec_false fact986) (dec_false fact993) (dec_true fact1023)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact1025, realises725⟩
-- 10000000000101000000101: sum(plane, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness757 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises757 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  Core.mk_realises 5253121 (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_true fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow757 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1377, realises757⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1379, fact1381, fact1383, fact1385, Shared01.fact1406, Shared01.fact1426, Shared01.fact1422, fact1387, Shared01.fact1413, fact1389, fact1390, fact1392, Shared01.fact1403, fact1394, fact1396, Shared01.fact1399, fact1398, fact1400, fact1402, fact1404, Shared01.fact1410, Shared01.fact1418, Shared01.fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1379) (dec_false fact1381) (dec_false fact1383) (dec_false fact1385) (dec_false Shared01.fact1406) (dec_false Shared01.fact1426) (dec_false Shared01.fact1422) (dec_false fact1387) (dec_true Shared01.fact1413) (dec_false fact1389) (dec_false fact1390) (dec_true fact1392) (dec_true Shared01.fact1403) (dec_true fact1394) (dec_false fact1396) (dec_false Shared01.fact1399) (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_false fact1404) (dec_true Shared01.fact1410) (dec_false Shared01.fact1418) (dec_true Shared01.fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared01.fact1424, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1378, fact1380, fact1382, fact1384, Shared02.fact1249, Shared02.fact1266, Shared02.fact1262, fact1386, Shared02.fact1260, fact1388, fact1405, fact1391, Shared02.fact1248, fact1393, fact1395, Shared02.fact1244, fact1397, fact1399, fact1401, fact1403, Shared02.fact1253, Shared02.fact1261, Shared02.fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1378) (dec_false fact1380) (dec_false fact1382) (dec_false fact1384) (dec_false Shared02.fact1249) (dec_false Shared02.fact1266) (dec_false Shared02.fact1262) (dec_false fact1386) (dec_true Shared02.fact1260) (dec_false fact1388) (dec_true fact1405) (dec_true fact1391) (dec_true Shared02.fact1248) (dec_true fact1393) (dec_false fact1395) (dec_false Shared02.fact1244) (dec_false fact1397) (dec_false fact1399) (dec_false fact1401) (dec_false fact1403) (dec_true Shared02.fact1253) (dec_false Shared02.fact1261) (dec_true Shared02.fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared02.fact1265, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_false fact1427) (dec_true fact1428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1429, realises802⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_true fact1450) (dec_false fact1451) (dec_true fact1452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1453, realises826⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1454, fact1455, fact1456, fact1457, Shared03.fact1330, Shared03.fact1351, Shared03.fact1347, fact1458, Shared03.fact1338, fact1459, fact1460, fact1461, Shared03.fact1327, fact1462, fact1463, Shared03.fact1324, fact1464, fact1465, fact1466, fact1467, Shared03.fact1334, Shared03.fact1343, Shared03.fact1319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false Shared03.fact1330) (dec_false Shared03.fact1351) (dec_false Shared03.fact1347) (dec_false fact1458) (dec_true Shared03.fact1338) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true Shared03.fact1327) (dec_true fact1462) (dec_false fact1463) (dec_true Shared03.fact1324) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true Shared03.fact1334) (dec_false Shared03.fact1343) (dec_true Shared03.fact1319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, Shared03.fact1349, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_true fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1491, realises847⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1495, fact1500, fact1506, fact1504, fact1507, fact1509, fact1508, fact1494, fact1512, fact1510, fact1511, fact1514, fact1517, fact1513, fact1518, fact1519, fact1520, fact1525, fact1502, fact1498, fact1501, fact1526, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1495) (dec_false fact1500) (dec_false fact1506) (dec_false fact1504) (dec_true fact1507) (dec_true fact1509) (dec_true fact1508) (dec_true fact1494) (dec_true fact1512) (dec_true fact1510) (dec_true fact1511) (dec_true fact1514) (dec_false fact1517) (dec_true fact1513) (dec_true fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1525) (dec_false fact1502) (dec_false fact1498) (dec_true fact1501) (dec_false fact1526) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1493, realises862⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1528, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1528) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1552, realises906⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1576, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared03.fact1184, Shared01.fact670, Shared01.fact643, Shared01.fact642, Shared03.fact1166, Shared01.fact671, Shared01.fact666, Shared03.fact1135, Shared03.fact1178, Shared03.fact1143, Shared03.fact1147, Shared03.fact1158, Shared03.fact1151, Shared01.fact659, Shared03.fact1153, Shared01.fact644, Shared03.fact1175, Shared01.fact672, Shared03.fact1170, Shared03.fact1163, Shared01.fact658, Shared01.fact664, Shared01.fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared03.fact1184) (dec_true Shared01.fact670) (dec_true Shared01.fact643) (dec_true Shared01.fact642) (dec_true Shared03.fact1166) (dec_true Shared01.fact671) (dec_true Shared01.fact666) (dec_false Shared03.fact1135) (dec_false Shared03.fact1178) (dec_false Shared03.fact1143) (dec_false Shared03.fact1147) (dec_true Shared03.fact1158) (dec_false Shared03.fact1151) (dec_true Shared01.fact659) (dec_false Shared03.fact1153) (dec_true Shared01.fact644) (dec_false Shared03.fact1175) (dec_false Shared01.fact672) (dec_false Shared03.fact1170) (dec_false Shared03.fact1163) (dec_true Shared01.fact658) (dec_true Shared01.fact664) (dec_true Shared01.fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared03.fact1188, realises972⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1600, realises983⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact1305, fact1602, fact1603, fact1604, Shared03.fact1300, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, Shared03.fact1287, fact1613, fact1618, fact1620, fact1624, fact1627, fact1628, fact1629, Shared03.fact1294, fact1630, fact1631, fact1632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false Shared03.fact1305) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false Shared03.fact1300) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true Shared03.fact1287) (dec_false fact1613) (dec_true fact1618) (dec_false fact1620) (dec_true fact1624) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true Shared03.fact1294) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1313, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1658, fact1663, fact1664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_true fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_true fact1658) (dec_true fact1663) (dec_false fact1664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1665, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1680, fact1681, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1680) (dec_false fact1681) (dec_false fact1684) (dec_true fact1685) (dec_false fact1686) (dec_true fact1687) (dec_false fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1699, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_true fact1711) (dec_true fact1713) (dec_true fact1714) (dec_false fact1715) (dec_true fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_true fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1724, realises1132⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨Shared03.fact1306, Shared03.fact1315, fact1725, fact1726, Shared03.fact1301, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, Shared03.fact1288, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, Shared03.fact1295, fact1740, fact1741, fact1742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false Shared03.fact1306) (dec_false Shared03.fact1315) (dec_false fact1725) (dec_false fact1726) (dec_false Shared03.fact1301) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true Shared03.fact1288) (dec_false fact1733) (dec_true fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_true Shared03.fact1295) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, Shared03.fact1314, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_true fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_true fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1766, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_true fact1778) (dec_true fact1779) (dec_true fact1780) (dec_false fact1781) (dec_true fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_true fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1790, realises1147⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
