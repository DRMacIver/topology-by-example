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
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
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
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.IsolatedComposition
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp13 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp16 := (TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)
private noncomputable abbrev sp18 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp19 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp27 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp28 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp29 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp30 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp38 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp40 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)
private noncomputable abbrev sp41 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp44 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp45 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp50 := (TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp53 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp55 := (TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := (TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp57 := (TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp59 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp60 := (TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp62 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp64 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp69 := TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp70 := TopologyByExample.OpenExtension (TopologyByExample.MetricFan)
private noncomputable abbrev sp71 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp73 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp74 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp75 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp76 := OnePoint TopologyByExample.OpenLongRay
private theorem fact0 : TopologyByExample.TDSpace (sp28) :=
  propLogic37 _ _ _ Shared02.fact591 Shared02.fact996 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1 : ¬(T1Space (sp28)) :=
  propLogic36 _ _ _ Shared02.fact998 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic36 _ _ _ Shared02.fact990 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact3 : ¬(T2Space (sp28)) :=
  propLogic36 _ _ _ Shared02.fact999 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp28) :=
  propLogic37 _ _ _ Shared02.fact604 Shared02.fact986 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic36 _ _ _ Shared02.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic36 _ _ _ Shared02.fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic34 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact12 : ¬(CompactSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic36 _ _ _ Shared02.fact981 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic34 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact18 : ¬(Finite (sp28)) :=
  propLogic34 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact19 : ¬(Countable (sp28)) :=
  propLogic34 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp28)) :=
  propLogic34 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp28)) :=
  propLogic34 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact22 : ¬(BaireSpace (sp28)) :=
  propLogic36 _ _ _ Shared02.fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact23 : T0Space (sp28) :=
  propLogic37 _ _ _ Shared02.fact584 Shared02.fact997 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp37) :=
  propLogic37 _ _ _ Shared02.fact591 Shared03.fact1307 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp37) :=
  propLogic37 _ _ _ Shared02.fact577 Shared03.fact1311 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic36 _ _ _ Shared00.fact1022 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp37)) :=
  propLogic36 _ _ _ Shared00.fact1025 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp37) :=
  propLogic37 _ _ _ Shared02.fact604 Shared03.fact1302 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic36 _ _ _ Shared00.fact738 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic36 _ _ _ Shared00.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic34 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : ¬(CompactSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic36 _ _ _ Shared00.fact696 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp37)) :=
  propLogic34 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp37)) :=
  propLogic34 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp37)) :=
  propLogic34 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp37)) :=
  propLogic34 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp37)) :=
  propLogic36 _ _ _ Shared00.fact691 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp37) :=
  propLogic37 _ _ _ Shared02.fact584 Shared03.fact1309 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h100 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h100
  have h101 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h100
    exact (inferInstance))
  let : Nonempty Bool := h101
  have h99 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h100
    let h_nonempty := h101
    exact (inferInstance))
  exact h99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty TopologyByExample.NatUpperSpace := by
  have h103 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h103
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h102 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h104 : Nonempty TopologyByExample.NatUpperSpace := condition49
  propLogic67 _ _ _ Shared00.fact550 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact51 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic12 _ _ _ fact50 («conditional_rule.sum-kc-space» (X := (sp76)) (Y := (sp53)))
private theorem fact52 : ¬(T2Space (sp53)) :=
  have _h109 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h110 : Nonempty TopologyByExample.NatUpperSpace := condition49
  propLogic35 _ _ _ Shared00.fact554 («conditional_rule.product-t2» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact53 : ¬(T2Space (sp18)) :=
  propLogic12 _ _ _ fact52 («conditional_rule.sum-t2» (X := (sp76)) (Y := (sp53)))
private theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact146 («conditional_rule.sum-well-filtered» (X := (sp76)) (Y := (sp53)))
private theorem fact55 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact136 («conditional_rule.sum-sober» (X := (sp76)) (Y := (sp53)))
private theorem fact56 : ¬(LocallyPathConnectedSpace (sp76)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact57 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp76)))
private theorem fact58 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic19 _ _ _ fact57 («conditional_rule.sum-alexandrov» (X := (sp76)) (Y := (sp53)))
private theorem fact59 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic7 _ _ _ Shared02.fact1481 fact57 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp76)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic19 _ _ _ fact59 («conditional_rule.sum-scott» (X := (sp76)) (Y := (sp53)))
private theorem fact61 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact62 : TopologyByExample.KCSpace (sp76) :=
  propLogic137 _ _ _ _ _ _ _ _ _ _ Shared03.fact791 fact61 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact64 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact66 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ _ fact64 fact66 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic21 _ _ fact67 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(PrespectralSpace (sp76)) :=
  propLogic5 _ _ _ fact62 fact68 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp76)))
private theorem fact70 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp76)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic19 _ _ _ fact70 («conditional_rule.sum-b-space» (X := (sp76)) (Y := (sp53)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic7 _ _ _ Shared02.fact1481 fact57 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp76)))
private theorem fact73 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic19 _ _ _ fact72 («conditional_rule.sum-c-space» (X := (sp76)) (Y := (sp53)))
private theorem fact74 : ¬(CompactSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact92 («conditional_rule.sum-compact» (X := (sp76)) (Y := (sp53)))
private theorem fact75 : TopologyByExample.SoberSpace (sp76) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared03.fact791 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact76 : LocallyCompactSpace (sp76) :=
  propLogic47 _ _ _ fact75 Shared02.fact1476 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp76)))
private theorem fact77 : LocallyCompactSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact96 Shared03.fact99 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : LocallyCompactSpace (sp18) :=
  propLogic66 _ _ _ fact76 fact77 («conditional_rule.sum-locally-compact» (X := (sp76)) (Y := (sp53)))
private theorem fact79 : ¬(PrespectralSpace (sp18)) :=
  propLogic19 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (sp76)) (Y := (sp53)))
private theorem fact80 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact87 («conditional_rule.sum-coherent» (X := (sp76)) (Y := (sp53)))
private theorem fact81 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact82 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ fact82 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact84 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic21 _ _ fact83 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact85 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic19 _ _ _ fact84 («conditional_rule.sum-noetherian» (X := (sp76)) (Y := (sp53)))
private theorem fact86 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic19 _ _ _ fact68 («conditional_rule.sum-zero-dimensional» (X := (sp76)) (Y := (sp53)))
private theorem fact87 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ fact82 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact88 : ¬(Finite (sp76)) :=
  propLogic27 _ _ fact87 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact89 : ¬(Finite (sp18)) :=
  propLogic19 _ _ _ fact88 («conditional_rule.sum-finite» (X := (sp76)) (Y := (sp53)))
private theorem fact90 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact91 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ fact90 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact93 : ¬(Countable (sp76)) :=
  propLogic27 _ _ fact92 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact94 : ¬(Countable (sp18)) :=
  propLogic19 _ _ _ fact93 («conditional_rule.sum-countable» (X := (sp76)) (Y := (sp53)))
private theorem fact95 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact96 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact97 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic49 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact98 : ¬(FirstCountableTopology (sp76)) :=
  propLogic144 _ _ _ Shared03.fact797 fact97 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(FirstCountableTopology (sp18)) :=
  propLogic19 _ _ _ fact98 («conditional_rule.sum-first-countable» (X := (sp76)) (Y := (sp53)))
private theorem fact100 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact101 : ¬(SecondCountableTopology (sp76)) :=
  propLogic21 _ _ fact100 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact102 : ¬(SecondCountableTopology (sp18)) :=
  propLogic19 _ _ _ fact101 («conditional_rule.sum-second-countable» (X := (sp76)) (Y := (sp53)))
private theorem fact103 : ¬(BaireSpace (sp53)) :=
  have _h197 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h198 : Nonempty TopologyByExample.NatUpperSpace := condition49
  propLogic80 _ _ _ _ _ _ _ Shared03.fact679 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact104 : ¬(BaireSpace (sp18)) :=
  propLogic12 _ _ _ fact103 («conditional_rule.sum-baire» (X := (sp76)) (Y := (sp53)))
private theorem fact105 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic36 _ _ _ Shared01.fact1126 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact106 : ¬(T2Space (sp12)) :=
  propLogic36 _ _ _ Shared01.fact1135 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact107 : LocallyCompactSpace (sp12) :=
  propLogic37 _ _ _ Shared03.fact875 Shared01.fact1127 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact108 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic36 _ _ _ Shared01.fact1137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact109 : ¬(BaireSpace (sp12)) :=
  propLogic36 _ _ _ Shared01.fact1103 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact110 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact1732 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact111 : ¬(T1Space (sp66)) :=
  propLogic38 _ _ _ Shared02.fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic38 _ _ _ Shared02.fact1332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact113 : ¬(T2Space (sp66)) :=
  propLogic38 _ _ _ Shared02.fact1336 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact115 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact780 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact116 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact781 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact117 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic35 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact118 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact119 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact121 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact122 : ¬(CompactSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact123 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact124 : ¬(PrespectralSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact125 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic83 _ _ _ Shared02.fact593 Shared03.fact1716 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact128 : ¬(Finite (sp66)) :=
  propLogic35 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact129 : ¬(Countable (sp66)) :=
  propLogic35 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact130 : ¬(FirstCountableTopology (sp66)) :=
  propLogic35 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact131 : ¬(SecondCountableTopology (sp66)) :=
  propLogic35 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact132 : ¬(BaireSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact1713 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact133 : T0Space (sp66) :=
  propLogic83 _ _ _ Shared02.fact584 Shared03.fact779 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact134 : TopologyByExample.TDSpace (sp67) :=
  propLogic83 _ _ _ Shared02.fact591 Shared03.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact135 : ¬(T1Space (sp67)) :=
  propLogic38 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact137 : ¬(T2Space (sp67)) :=
  propLogic38 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact138 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact141 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic35 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact145 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact146 : ¬(CompactSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact147 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact148 : ¬(PrespectralSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact149 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic83 _ _ _ Shared02.fact593 Shared03.fact681 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic35 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact152 : ¬(Finite (sp67)) :=
  propLogic35 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact153 : ¬(Countable (sp67)) :=
  propLogic35 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact154 : ¬(FirstCountableTopology (sp67)) :=
  propLogic35 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact155 : ¬(SecondCountableTopology (sp67)) :=
  propLogic35 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact156 : ¬(BaireSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact157 : T0Space (sp67) :=
  propLogic83 _ _ _ Shared02.fact584 Shared03.fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact158 : TopologyByExample.TDSpace (sp45) :=
  propLogic83 _ _ _ Shared02.fact591 Shared03.fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact159 : ¬(T1Space (sp45)) :=
  propLogic38 _ _ _ Shared03.fact747 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact738 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact161 : ¬(T2Space (sp45)) :=
  propLogic38 _ _ _ Shared03.fact748 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact162 : TopologyByExample.DSpace (sp45) :=
  propLogic83 _ _ _ Shared02.fact604 Shared03.fact732 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact163 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact164 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact743 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact165 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic35 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact166 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact169 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact170 : ¬(CompactSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact171 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact172 : ¬(PrespectralSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact173 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic83 _ _ _ Shared02.fact593 Shared03.fact728 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic35 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact176 : ¬(Finite (sp45)) :=
  propLogic35 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact177 : ¬(Countable (sp45)) :=
  propLogic35 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact178 : ¬(FirstCountableTopology (sp45)) :=
  propLogic35 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact179 : ¬(SecondCountableTopology (sp45)) :=
  propLogic35 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact180 : ¬(BaireSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact725 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact181 : T0Space (sp45) :=
  propLogic83 _ _ _ Shared02.fact584 Shared03.fact746 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact182 : TopologyByExample.TDSpace (sp74) :=
  propLogic66 _ _ _ Shared02.fact591 Shared03.fact744 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact183 : T1Space (sp74) :=
  propLogic66 _ _ _ Shared02.fact577 Shared03.fact217 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact185 : ¬(T2Space (sp74)) :=
  propLogic12 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact186 : TopologyByExample.DSpace (sp74) :=
  propLogic66 _ _ _ Shared02.fact604 Shared03.fact218 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact187 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact242 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact188 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact243 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact189 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic12 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact740 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact719 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact718 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact193 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic19 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact194 : ¬(CompactSpace (sp74)) :=
  propLogic19 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact195 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic19 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact196 : ¬(PrespectralSpace (sp74)) :=
  propLogic19 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic66 _ _ _ Shared02.fact593 Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic19 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact200 : ¬(Finite (sp74)) :=
  propLogic12 _ _ _ Shared03.fact735 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact201 : ¬(Countable (sp74)) :=
  propLogic19 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact202 : ¬(FirstCountableTopology (sp74)) :=
  propLogic19 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact203 : ¬(SecondCountableTopology (sp74)) :=
  propLogic19 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact204 : ¬(BaireSpace (sp74)) :=
  propLogic12 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact205 : T0Space (sp74) :=
  propLogic66 _ _ _ Shared02.fact584 Shared03.fact253 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact206 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic14 _ _ fact110 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty TopologyByExample.MisraE0 := by
  have h407 : Nonempty TopologyByExample.MisraE0 := inferInstance
  exact h407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition208 : Nonempty (sp66) := by
  have h408 : Nonempty TopologyByExample.MisraE0 := condition207
  let : Nonempty TopologyByExample.MisraE0 := h408
  have h406 : Nonempty (sp66) := inferInstance
  exact h406
private theorem fact209 : ¬(T1Space (sp34)) :=
  have _h409 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h412 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact211 : ¬(T2Space (sp34)) :=
  have _h415 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact212 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic14 _ _ fact114 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact213 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic14 _ _ fact115 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact214 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic14 _ _ fact116 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic14 _ _ fact117 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic14 _ _ fact118 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic14 _ _ fact119 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic14 _ _ fact120 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic14 _ _ fact121 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact220 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact221 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic14 _ _ fact123 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact222 : ¬(PrespectralSpace (sp34)) :=
  propLogic14 _ _ fact124 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic18 _ _ fact125 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic14 _ _ fact126 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h444 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact226 : ¬(Finite (sp34)) :=
  propLogic14 _ _ fact128 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact227 : ¬(Countable (sp34)) :=
  propLogic14 _ _ fact129 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact228 : ¬(FirstCountableTopology (sp34)) :=
  propLogic14 _ _ fact130 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact229 : ¬(SecondCountableTopology (sp34)) :=
  propLogic14 _ _ fact131 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact230 : ¬(BaireSpace (sp34)) :=
  propLogic14 _ _ fact132 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact231 : T0Space (sp34) :=
  propLogic18 _ _ fact133 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact232 : TopologyByExample.TDSpace (sp48) :=
  propLogic18 _ _ fact182 («conditional_rule.open-extension-t-d» (X := (sp74)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition233 : Nonempty (sp74) := by
  have h462 : Nonempty TopologyByExample.MisraE0 := condition207
  let : Nonempty TopologyByExample.MisraE0 := h462
  have h461 : Nonempty (sp74) := inferInstance
  exact h461
private theorem fact234 : ¬(T1Space (sp48)) :=
  have _h463 : Nonempty (sp74) := condition233
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp74)))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h466 : Nonempty (sp74) := condition233
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp74)))
private theorem fact236 : ¬(T2Space (sp48)) :=
  have _h469 : Nonempty (sp74) := condition233
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp74)))
private theorem fact237 : TopologyByExample.DSpace (sp48) :=
  propLogic18 _ _ fact186 («conditional_rule.open-extension-d-space» (X := (sp74)))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic14 _ _ fact187 («conditional_rule.open-extension-well-filtered» (X := (sp74)))
private theorem fact239 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic14 _ _ fact188 («conditional_rule.open-extension-sober» (X := (sp74)))
private theorem fact240 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic14 _ _ fact189 («conditional_rule.open-extension-alexandrov» (X := (sp74)))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic14 _ _ fact190 («conditional_rule.open-extension-scott» (X := (sp74)))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic14 _ _ fact191 («conditional_rule.open-extension-b-space» (X := (sp74)))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic14 _ _ fact192 («conditional_rule.open-extension-c-space» (X := (sp74)))
private theorem fact244 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic14 _ _ fact193 («conditional_rule.open-extension-core-compact» (X := (sp74)))
private theorem fact245 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp74)))
private theorem fact246 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic14 _ _ fact195 («conditional_rule.open-extension-locally-compact» (X := (sp74)))
private theorem fact247 : ¬(PrespectralSpace (sp48)) :=
  propLogic14 _ _ fact196 («conditional_rule.open-extension-compact-open-basis» (X := (sp74)))
private theorem fact248 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic18 _ _ fact197 («conditional_rule.open-extension-coherent» (X := (sp74)))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic14 _ _ fact198 («conditional_rule.open-extension-noetherian» (X := (sp74)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h498 : Nonempty (sp74) := condition233
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact251 : ¬(Finite (sp48)) :=
  propLogic14 _ _ fact200 («conditional_rule.open-extension-finite» (X := (sp74)))
private theorem fact252 : ¬(Countable (sp48)) :=
  propLogic14 _ _ fact201 («conditional_rule.open-extension-countable» (X := (sp74)))
private theorem fact253 : ¬(FirstCountableTopology (sp48)) :=
  propLogic14 _ _ fact202 («conditional_rule.open-extension-first-countable» (X := (sp74)))
private theorem fact254 : ¬(SecondCountableTopology (sp48)) :=
  propLogic14 _ _ fact203 («conditional_rule.open-extension-second-countable» (X := (sp74)))
private theorem fact255 : ¬(BaireSpace (sp48)) :=
  propLogic14 _ _ fact204 («conditional_rule.open-extension-baire» (X := (sp74)))
private theorem fact256 : T0Space (sp48) :=
  propLogic18 _ _ fact205 («conditional_rule.open-extension-t0» (X := (sp74)))
private theorem fact257 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1207 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(T1Space (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1210 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1203 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : ¬(T2Space (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1211 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1201 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1212 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact263 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1205 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic19 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact1396 Shared00.fact1200 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : ¬(CompactSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact270 : LocallyCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact1395 Shared00.fact1204 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact271 : ¬(PrespectralSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact272 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1196 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact275 : ¬(Finite (sp20)) :=
  propLogic19 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : ¬(Countable (sp20)) :=
  propLogic19 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact277 : FirstCountableTopology (sp20) :=
  propLogic66 _ _ _ Shared03.fact1405 Shared00.fact1202 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact278 : ¬(SecondCountableTopology (sp20)) :=
  propLogic19 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact279 : ¬(BaireSpace (sp20)) :=
  propLogic12 _ _ _ Shared00.fact1195 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact280 : T0Space (sp20) :=
  propLogic66 _ _ _ Shared03.fact1414 Shared00.fact1208 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact281 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic12 _ _ _ Shared00.fact1231 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : ¬(T2Space (sp35)) :=
  propLogic12 _ _ _ Shared00.fact1242 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact203 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact285 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic19 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact286 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : ¬(CompactSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : LocallyCompactSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact1395 Shared00.fact1232 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(PrespectralSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact155 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : ¬(Finite (sp35)) :=
  propLogic19 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact296 : ¬(BaireSpace (sp35)) :=
  propLogic12 _ _ _ Shared00.fact1217 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact297 : TopologyByExample.TDSpace (sp27) :=
  propLogic37 _ _ _ Shared03.fact1411 Shared02.fact996 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact298 : ¬(T1Space (sp27)) :=
  propLogic36 _ _ _ Shared02.fact998 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact299 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic36 _ _ _ Shared02.fact990 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact300 : ¬(T2Space (sp27)) :=
  propLogic36 _ _ _ Shared02.fact999 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact301 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic1 _ _ Shared03.fact1410 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact302 : TopologyByExample.DSpace (sp27) :=
  propLogic37 _ _ _ fact301 Shared02.fact986 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic36 _ _ _ Shared02.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic36 _ _ _ Shared02.fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact305 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic34 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic34 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic34 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic34 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact309 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic37 _ _ _ Shared03.fact1396 Shared02.fact984 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact310 : ¬(CompactSpace (sp27)) :=
  propLogic34 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact311 : LocallyCompactSpace (sp27) :=
  propLogic37 _ _ _ Shared03.fact1395 Shared02.fact991 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact312 : ¬(PrespectralSpace (sp27)) :=
  propLogic34 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact313 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic36 _ _ _ Shared02.fact981 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic34 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic34 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact316 : ¬(Finite (sp27)) :=
  propLogic34 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact317 : ¬(Countable (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact318 : FirstCountableTopology (sp27) :=
  propLogic37 _ _ _ Shared03.fact1405 Shared02.fact988 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact319 : ¬(SecondCountableTopology (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact320 : ¬(BaireSpace (sp27)) :=
  propLogic36 _ _ _ Shared02.fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact321 : T0Space (sp27) :=
  propLogic37 _ _ _ Shared03.fact1414 Shared02.fact997 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact322 : TopologyByExample.TDSpace (sp36) :=
  propLogic37 _ _ _ Shared03.fact1411 Shared03.fact1307 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact323 : T1Space (sp36) :=
  propLogic37 _ _ _ Shared03.fact1410 Shared03.fact1311 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact324 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic36 _ _ _ Shared00.fact1022 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact325 : ¬(T2Space (sp36)) :=
  propLogic36 _ _ _ Shared00.fact1025 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact326 : TopologyByExample.DSpace (sp36) :=
  propLogic37 _ _ _ fact301 Shared03.fact1302 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact327 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic36 _ _ _ Shared00.fact738 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact328 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic36 _ _ _ Shared00.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact329 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic34 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact330 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic34 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact331 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic34 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact332 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic34 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact333 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic37 _ _ _ Shared03.fact1396 Shared03.fact1299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : ¬(CompactSpace (sp36)) :=
  propLogic34 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : LocallyCompactSpace (sp36) :=
  propLogic37 _ _ _ Shared03.fact1395 Shared00.fact1023 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(PrespectralSpace (sp36)) :=
  propLogic34 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic36 _ _ _ Shared00.fact696 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic34 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic34 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : ¬(Finite (sp36)) :=
  propLogic34 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : ¬(Countable (sp36)) :=
  propLogic34 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : FirstCountableTopology (sp36) :=
  propLogic37 _ _ _ Shared03.fact1405 Shared03.fact1304 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : ¬(SecondCountableTopology (sp36)) :=
  propLogic34 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : ¬(BaireSpace (sp36)) :=
  propLogic36 _ _ _ Shared00.fact691 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : T0Space (sp36) :=
  propLogic37 _ _ _ Shared03.fact1414 Shared03.fact1309 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic14 _ _ fact257 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition347 : Nonempty TopologyByExample.LongRay := by
  have h694 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition348 : Nonempty (sp20) := by
  have h695 : Nonempty TopologyByExample.LongRay := condition347
  let : Nonempty TopologyByExample.LongRay := h695
  have h693 : Nonempty (sp20) := inferInstance
  exact h693
private theorem fact349 : ¬(T1Space (sp8)) :=
  have _h696 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h699 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact351 : ¬(T2Space (sp8)) :=
  have _h702 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic14 _ _ fact261 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic14 _ _ fact262 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ fact263 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic14 _ _ fact264 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic14 _ _ fact265 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic14 _ _ fact266 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ fact267 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic18 _ _ fact268 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact360 : CompactSpace (sp8) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact361 : LocallyCompactSpace (sp8) :=
  propLogic18 _ _ fact270 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact362 : ¬(PrespectralSpace (sp8)) :=
  propLogic14 _ _ fact271 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact363 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic14 _ _ fact272 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic14 _ _ fact273 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h731 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact366 : ¬(Finite (sp8)) :=
  propLogic14 _ _ fact275 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact367 : ¬(Countable (sp8)) :=
  propLogic14 _ _ fact276 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact368 : FirstCountableTopology (sp8) :=
  propLogic18 _ _ fact277 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact369 : ¬(SecondCountableTopology (sp8)) :=
  propLogic14 _ _ fact278 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact370 : ¬(BaireSpace (sp8)) :=
  propLogic14 _ _ fact279 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact371 : T0Space (sp8) :=
  propLogic18 _ _ fact280 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact1732 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact373 : ¬(T1Space (sp65)) :=
  propLogic38 _ _ _ Shared02.fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic38 _ _ _ Shared02.fact1332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact375 : ¬(T2Space (sp65)) :=
  propLogic38 _ _ _ Shared02.fact1336 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact780 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact781 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic35 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic35 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic35 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic35 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic83 _ _ _ Shared03.fact1396 Shared03.fact1724 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact384 : ¬(CompactSpace (sp65)) :=
  propLogic35 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact385 : LocallyCompactSpace (sp65) :=
  propLogic83 _ _ _ Shared03.fact1395 Shared03.fact1723 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact386 : ¬(PrespectralSpace (sp65)) :=
  propLogic35 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact387 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic83 _ _ _ Shared01.fact617 Shared03.fact1716 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic35 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic35 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact390 : ¬(Finite (sp65)) :=
  propLogic35 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact391 : ¬(Countable (sp65)) :=
  propLogic35 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact392 : FirstCountableTopology (sp65) :=
  propLogic83 _ _ _ Shared03.fact1405 Shared03.fact759 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact393 : ¬(SecondCountableTopology (sp65)) :=
  propLogic35 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact394 : ¬(BaireSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact1713 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact395 : T0Space (sp65) :=
  propLogic83 _ _ _ Shared03.fact1414 Shared03.fact779 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact250 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : ¬(T1Space (sp41)) :=
  propLogic36 _ _ _ Shared01.fact938 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic36 _ _ _ Shared01.fact936 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : ¬(T2Space (sp41)) :=
  propLogic36 _ _ _ Shared01.fact939 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : TopologyByExample.DSpace (sp41) :=
  propLogic37 _ _ _ fact301 Shared03.fact220 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact246 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact403 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic34 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact1396 Shared03.fact211 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact408 : ¬(CompactSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : LocallyCompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact1395 Shared01.fact937 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(PrespectralSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic37 _ _ _ Shared01.fact617 Shared01.fact933 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(Finite (sp41)) :=
  propLogic34 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(Countable (sp41)) :=
  propLogic34 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : FirstCountableTopology (sp41) :=
  propLogic37 _ _ _ Shared03.fact1405 Shared03.fact230 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : ¬(SecondCountableTopology (sp41)) :=
  propLogic34 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : ¬(BaireSpace (sp41)) :=
  propLogic36 _ _ _ Shared01.fact931 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : T0Space (sp41) :=
  propLogic37 _ _ _ Shared03.fact1414 Shared03.fact255 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : TopologyByExample.TDSpace (sp44) :=
  propLogic83 _ _ _ Shared03.fact1411 Shared03.fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact421 : ¬(T1Space (sp44)) :=
  propLogic38 _ _ _ Shared03.fact747 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact422 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact738 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact423 : ¬(T2Space (sp44)) :=
  propLogic38 _ _ _ Shared03.fact748 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact424 : TopologyByExample.DSpace (sp44) :=
  propLogic83 _ _ _ fact301 Shared03.fact732 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact425 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact426 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact743 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact427 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic35 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact428 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic35 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact429 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic35 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact430 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic35 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact431 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic83 _ _ _ Shared03.fact1396 Shared03.fact730 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact432 : ¬(CompactSpace (sp44)) :=
  propLogic35 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact433 : LocallyCompactSpace (sp44) :=
  propLogic83 _ _ _ Shared03.fact1395 Shared03.fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact434 : ¬(PrespectralSpace (sp44)) :=
  propLogic35 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact435 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic83 _ _ _ Shared01.fact617 Shared03.fact728 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact436 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic35 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact437 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic35 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact438 : ¬(Finite (sp44)) :=
  propLogic35 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact439 : ¬(Countable (sp44)) :=
  propLogic35 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact440 : FirstCountableTopology (sp44) :=
  propLogic83 _ _ _ Shared03.fact1405 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact441 : ¬(SecondCountableTopology (sp44)) :=
  propLogic35 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact442 : ¬(BaireSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact725 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact443 : T0Space (sp44) :=
  propLogic83 _ _ _ Shared03.fact1414 Shared03.fact746 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact444 : TopologyByExample.TDSpace (sp73) :=
  propLogic66 _ _ _ Shared03.fact1411 Shared03.fact744 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact445 : T1Space (sp73) :=
  propLogic66 _ _ _ Shared03.fact1410 Shared03.fact217 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact446 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact447 : ¬(T2Space (sp73)) :=
  propLogic12 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact448 : TopologyByExample.DSpace (sp73) :=
  propLogic66 _ _ _ fact301 Shared03.fact218 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact449 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact242 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact450 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact243 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact451 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic12 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact740 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact719 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact718 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact455 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic66 _ _ _ Shared03.fact1396 Shared03.fact206 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact456 : ¬(CompactSpace (sp73)) :=
  propLogic19 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact457 : LocallyCompactSpace (sp73) :=
  propLogic66 _ _ _ Shared03.fact1395 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact458 : ¬(PrespectralSpace (sp73)) :=
  propLogic19 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact459 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic66 _ _ _ Shared01.fact617 Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact460 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic19 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact462 : ¬(Finite (sp73)) :=
  propLogic12 _ _ _ Shared03.fact735 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact463 : ¬(Countable (sp73)) :=
  propLogic19 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact464 : FirstCountableTopology (sp73) :=
  propLogic66 _ _ _ Shared03.fact1405 Shared03.fact226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact465 : ¬(SecondCountableTopology (sp73)) :=
  propLogic19 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact466 : ¬(BaireSpace (sp73)) :=
  propLogic12 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact467 : T0Space (sp73) :=
  propLogic66 _ _ _ Shared03.fact1414 Shared03.fact253 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact468 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic14 _ _ fact372 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition469 : Nonempty (sp65) := by
  have h941 : Nonempty TopologyByExample.LongRay := condition347
  let : Nonempty TopologyByExample.LongRay := h941
  have h940 : Nonempty (sp65) := inferInstance
  exact h940
private theorem fact470 : ¬(T1Space (sp33)) :=
  have _h942 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h945 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact472 : ¬(T2Space (sp33)) :=
  have _h948 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact473 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic14 _ _ fact376 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact474 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic14 _ _ fact377 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact475 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic14 _ _ fact378 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact476 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ fact379 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact477 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic14 _ _ fact380 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact478 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic14 _ _ fact381 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact479 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic14 _ _ fact382 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact480 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic18 _ _ fact383 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact481 : CompactSpace (sp33) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact482 : LocallyCompactSpace (sp33) :=
  propLogic18 _ _ fact385 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact483 : ¬(PrespectralSpace (sp33)) :=
  propLogic14 _ _ fact386 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact484 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic18 _ _ fact387 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact485 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic14 _ _ fact388 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h977 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact487 : ¬(Finite (sp33)) :=
  propLogic14 _ _ fact390 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact488 : ¬(Countable (sp33)) :=
  propLogic14 _ _ fact391 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact489 : FirstCountableTopology (sp33) :=
  propLogic18 _ _ fact392 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact490 : ¬(SecondCountableTopology (sp33)) :=
  propLogic14 _ _ fact393 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact491 : ¬(BaireSpace (sp33)) :=
  propLogic14 _ _ fact394 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact492 : T0Space (sp33) :=
  propLogic18 _ _ fact395 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact493 : TopologyByExample.TDSpace (sp47) :=
  propLogic18 _ _ fact444 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition494 : Nonempty (sp73) := by
  have h995 : Nonempty TopologyByExample.LongRay := condition347
  let : Nonempty TopologyByExample.LongRay := h995
  have h994 : Nonempty (sp73) := inferInstance
  exact h994
private theorem fact495 : ¬(T1Space (sp47)) :=
  have _h996 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h999 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact497 : ¬(T2Space (sp47)) :=
  have _h1002 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact498 : TopologyByExample.DSpace (sp47) :=
  propLogic18 _ _ fact448 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic14 _ _ fact449 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic14 _ _ fact450 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic14 _ _ fact451 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic14 _ _ fact452 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic14 _ _ fact453 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic14 _ _ fact454 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact505 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic18 _ _ fact455 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact506 : CompactSpace (sp47) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact507 : LocallyCompactSpace (sp47) :=
  propLogic18 _ _ fact457 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact508 : ¬(PrespectralSpace (sp47)) :=
  propLogic14 _ _ fact458 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic18 _ _ fact459 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic14 _ _ fact460 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1031 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact512 : ¬(Finite (sp47)) :=
  propLogic14 _ _ fact462 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact513 : ¬(Countable (sp47)) :=
  propLogic14 _ _ fact463 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact514 : FirstCountableTopology (sp47) :=
  propLogic18 _ _ fact464 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact515 : ¬(SecondCountableTopology (sp47)) :=
  propLogic14 _ _ fact465 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact516 : ¬(BaireSpace (sp47)) :=
  propLogic14 _ _ fact466 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact517 : T0Space (sp47) :=
  propLogic18 _ _ fact467 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact518 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1046 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1047 : Nonempty TopologyByExample.NatUpperSpace := condition49
  propLogic35 _ _ _ Shared00.fact556 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : TopologyByExample.TDSpace (sp16) :=
  propLogic37 _ _ _ Shared02.fact591 Shared03.fact1807 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(T1Space (sp16)) :=
  propLogic36 _ _ _ Shared03.fact1815 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact964 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(T2Space (sp16)) :=
  propLogic36 _ _ _ Shared00.fact981 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic36 _ _ _ Shared03.fact1794 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact982 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic34 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : ¬(CompactSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(PrespectralSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact947 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic34 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(Finite (sp16)) :=
  propLogic34 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(Countable (sp16)) :=
  propLogic34 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(FirstCountableTopology (sp16)) :=
  propLogic34 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(SecondCountableTopology (sp16)) :=
  propLogic34 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : BaireSpace (sp16) :=
  propLogic37 _ _ _ Shared02.fact590 Shared03.fact1783 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : T0Space (sp16) :=
  propLogic37 _ _ _ Shared02.fact584 Shared03.fact1813 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : TopologyByExample.TDSpace (sp29) :=
  propLogic37 _ _ _ Shared02.fact591 Shared01.fact1035 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact544 : ¬(T1Space (sp29)) :=
  propLogic36 _ _ _ Shared01.fact1038 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact545 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic36 _ _ _ Shared01.fact1031 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact546 : ¬(T2Space (sp29)) :=
  propLogic36 _ _ _ Shared01.fact1039 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact547 : TopologyByExample.DSpace (sp29) :=
  propLogic37 _ _ _ Shared02.fact604 Shared01.fact1029 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact548 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic36 _ _ _ Shared01.fact1040 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact549 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic36 _ _ _ Shared01.fact1033 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact550 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic34 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact551 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact552 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact553 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact554 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact555 : ¬(CompactSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact556 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact557 : ¬(PrespectralSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact558 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic36 _ _ _ Shared01.fact1023 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact559 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact560 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic34 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact561 : ¬(Finite (sp29)) :=
  propLogic34 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact562 : ¬(Countable (sp29)) :=
  propLogic34 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact563 : ¬(FirstCountableTopology (sp29)) :=
  propLogic34 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact564 : ¬(SecondCountableTopology (sp29)) :=
  propLogic34 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact565 : BaireSpace (sp29) :=
  propLogic37 _ _ _ Shared02.fact590 Shared01.fact1022 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact566 : T0Space (sp29) :=
  propLogic37 _ _ _ Shared02.fact584 Shared01.fact1036 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact567 : TopologyByExample.TDSpace (sp38) :=
  propLogic37 _ _ _ Shared02.fact591 Shared02.fact418 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact568 : T1Space (sp38) :=
  propLogic37 _ _ _ Shared02.fact577 Shared00.fact1049 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact569 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic36 _ _ _ Shared00.fact1040 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact570 : ¬(T2Space (sp38)) :=
  propLogic36 _ _ _ Shared00.fact1050 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact571 : TopologyByExample.DSpace (sp38) :=
  propLogic37 _ _ _ Shared02.fact604 Shared02.fact384 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic36 _ _ _ Shared02.fact430 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic36 _ _ _ Shared02.fact412 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact574 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic34 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact575 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact576 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact577 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact578 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact579 : ¬(CompactSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact580 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact581 : ¬(PrespectralSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact582 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic36 _ _ _ Shared02.fact350 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact585 : ¬(Finite (sp38)) :=
  propLogic34 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact586 : ¬(Countable (sp38)) :=
  propLogic34 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact587 : ¬(FirstCountableTopology (sp38)) :=
  propLogic34 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact588 : ¬(SecondCountableTopology (sp38)) :=
  propLogic34 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact589 : BaireSpace (sp38) :=
  propLogic37 _ _ _ Shared02.fact590 Shared00.fact1029 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact590 : T0Space (sp38) :=
  propLogic37 _ _ _ Shared02.fact584 Shared02.fact425 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact591 : TopologyByExample.TDSpace (sp56) :=
  propLogic6 _ _ _ Shared02.fact591 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition592 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1197 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1197
private theorem fact593 : ¬(T1Space (sp56)) :=
  have _h1196 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1198 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1201 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1202 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact595 : ¬(T2Space (sp56)) :=
  have _h1205 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1206 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact596 : TopologyByExample.DSpace (sp56) :=
  propLogic6 _ _ _ Shared02.fact604 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact597 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic6 _ _ _ Shared02.fact612 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact598 : TopologyByExample.SoberSpace (sp56) :=
  propLogic6 _ _ _ Shared02.fact596 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact599 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h1215 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1216 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact581 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact600 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h1219 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic39 _ _ _ _ _ Shared02.fact610 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h1223 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact589 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h1227 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact592 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact603 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h1231 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact600 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact604 : ¬(CompactSpace (sp56)) :=
  have _h1235 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1236 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact595 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact605 : ¬(LocallyCompactSpace (sp56)) :=
  have _h1239 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1240 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic67 _ _ _ Shared02.fact599 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact606 : ¬(PrespectralSpace (sp56)) :=
  have _h1243 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1244 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact588 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact607 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h1247 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h1251 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact609 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1255 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1256 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact587 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact610 : ¬(Finite (sp56)) :=
  have _h1259 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1260 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact606 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact611 : ¬(Countable (sp56)) :=
  have _h1263 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1264 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared02.fact603 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact612 : ¬(FirstCountableTopology (sp56)) :=
  have _h1267 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic21 _ _ Shared02.fact608 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact613 : ¬(SecondCountableTopology (sp56)) :=
  have _h1270 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic21 _ _ Shared02.fact611 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact614 : BaireSpace (sp56) :=
  have _h1273 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1274 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic68 _ _ _ _ _ _ _ Shared02.fact590 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact615 : T0Space (sp56) :=
  propLogic6 _ _ _ Shared02.fact584 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact616 : TopologyByExample.TDSpace (sp60) :=
  propLogic17 _ _ _ Shared02.fact591 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact617 : T1Space (sp60) :=
  propLogic17 _ _ _ Shared02.fact577 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition618 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1284 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1284
private theorem fact619 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1283 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1285 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic76 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact620 : ¬(T2Space (sp60)) :=
  have _h1288 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1289 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact621 : TopologyByExample.DSpace (sp60) :=
  propLogic17 _ _ _ Shared02.fact604 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact622 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic17 _ _ _ Shared02.fact612 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact623 : TopologyByExample.SoberSpace (sp60) :=
  propLogic17 _ _ _ Shared02.fact596 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h1298 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1299 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact625 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h1302 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1303 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic24 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h1306 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1307 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h1310 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1311 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact628 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h1314 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1315 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic19 _ _ _ Shared02.fact600 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact629 : ¬(CompactSpace (sp60)) :=
  have _h1318 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1319 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic19 _ _ _ Shared02.fact595 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact630 : ¬(LocallyCompactSpace (sp60)) :=
  have _h1322 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1323 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic125 _ _ _ Shared02.fact599 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact631 : ¬(PrespectralSpace (sp60)) :=
  have _h1326 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1327 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic19 _ _ _ Shared02.fact588 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact632 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h1330 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1331 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic72 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h1334 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1335 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1338 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1339 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact635 : ¬(Finite (sp60)) :=
  have _h1342 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1343 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact636 : ¬(Countable (sp60)) :=
  have _h1346 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1347 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact637 : ¬(FirstCountableTopology (sp60)) :=
  have _h1350 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic21 _ _ Shared02.fact608 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact638 : ¬(SecondCountableTopology (sp60)) :=
  have _h1353 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic21 _ _ Shared02.fact611 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact639 : BaireSpace (sp60) :=
  have _h1356 : Nonempty TopologyByExample.MisraE0 := condition207
  have _h1357 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic71 _ _ _ _ _ _ _ Shared02.fact590 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact640 : T0Space (sp60) :=
  propLogic17 _ _ _ Shared02.fact584 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact641 : TopologyByExample.TDSpace (sp24) :=
  propLogic18 _ _ fact616 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition642 : Nonempty (sp60) := by
  have h1365 : Nonempty TopologyByExample.MisraE0 := condition207
  let : Nonempty TopologyByExample.MisraE0 := h1365
  have h1366 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1366
  have h1364 : Nonempty (sp60) := inferInstance
  exact h1364
private theorem fact643 : ¬(T1Space (sp24)) :=
  have _h1367 : Nonempty (sp60) := condition642
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1370 : Nonempty (sp60) := condition642
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact645 : ¬(T2Space (sp24)) :=
  have _h1373 : Nonempty (sp60) := condition642
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact646 : TopologyByExample.DSpace (sp24) :=
  propLogic18 _ _ fact621 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact647 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic18 _ _ fact622 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact648 : TopologyByExample.SoberSpace (sp24) :=
  propLogic18 _ _ fact623 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact649 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic14 _ _ fact624 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact650 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic14 _ _ fact625 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact651 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic14 _ _ fact626 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact652 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic14 _ _ fact627 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact653 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic14 _ _ fact628 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact654 : CompactSpace (sp24) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact655 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic14 _ _ fact630 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact656 : ¬(PrespectralSpace (sp24)) :=
  propLogic14 _ _ fact631 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact657 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic14 _ _ fact632 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact658 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic14 _ _ fact633 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact659 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1402 : Nonempty (sp60) := condition642
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact660 : ¬(Finite (sp24)) :=
  propLogic14 _ _ fact635 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact661 : ¬(Countable (sp24)) :=
  propLogic14 _ _ fact636 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact662 : ¬(FirstCountableTopology (sp24)) :=
  propLogic14 _ _ fact637 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact663 : ¬(SecondCountableTopology (sp24)) :=
  propLogic14 _ _ fact638 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact664 : BaireSpace (sp24) :=
  propLogic18 _ _ fact639 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact665 : T0Space (sp24) :=
  propLogic18 _ _ fact640 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact666 : TopologyByExample.TDSpace (sp3) :=
  propLogic18 _ _ Shared02.fact1482 («conditional_rule.closed-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition667 : Nonempty (sp76) := by
  have h1420 : Nonempty (sp76) := inferInstance
  exact h1420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition668 : Nonempty (sp18) := by
  have h1421 : Nonempty (sp76) := condition667
  let : Nonempty (sp76) := h1421
  have h1419 : Nonempty (sp18) := inferInstance
  exact h1419
private theorem fact669 : ¬(T1Space (sp3)) :=
  have _h1422 : Nonempty (sp18) := condition668
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1425 : Nonempty (sp18) := condition668
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact671 : ¬(T2Space (sp3)) :=
  have _h1428 : Nonempty (sp18) := condition668
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact672 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic14 _ _ Shared02.fact1478 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic14 _ _ fact54 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact674 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic14 _ _ fact55 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact675 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic13 _ _ fact58 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact676 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic25 _ _ _ fact60 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact677 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic14 _ _ fact71 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact678 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic14 _ _ fact73 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact679 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic18 _ _ Shared02.fact1477 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact680 : ¬(CompactSpace (sp3)) :=
  propLogic14 _ _ fact74 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact681 : LocallyCompactSpace (sp3) :=
  propLogic18 _ _ fact78 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact682 : ¬(PrespectralSpace (sp3)) :=
  propLogic14 _ _ fact79 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact683 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic14 _ _ fact80 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic14 _ _ fact85 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1457 : Nonempty (sp18) := condition668
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact686 : ¬(Finite (sp3)) :=
  propLogic14 _ _ fact89 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact687 : ¬(Countable (sp3)) :=
  propLogic14 _ _ fact94 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact688 : ¬(FirstCountableTopology (sp3)) :=
  propLogic14 _ _ fact99 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact689 : ¬(SecondCountableTopology (sp3)) :=
  propLogic14 _ _ fact102 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact690 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact691 : T0Space (sp3) :=
  propLogic18 _ _ Shared02.fact1485 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact692 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp12)) :=
  propLogic18 _ _ fact107 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition693 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1475 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1475
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp54)) :=
  have _h1474 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1476 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic38 _ _ _ Shared03.fact912 («conditional_rule.product-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact695 : ¬(T1Space (sp54)) :=
  have _h1479 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1480 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic38 _ _ _ Shared03.fact950 («conditional_rule.product-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact696 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1483 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1484 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic67 _ _ _ Shared00.fact550 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact697 : ¬(T2Space (sp54)) :=
  have _h1487 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1488 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared00.fact554 («conditional_rule.product-t2» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact698 : TopologyByExample.DSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact216 Shared03.fact937 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact699 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic6 _ _ _ Shared00.fact555 Shared03.fact877 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact700 : TopologyByExample.SoberSpace (sp54) :=
  propLogic6 _ _ _ Shared00.fact553 Shared03.fact876 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact701 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1497 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1498 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact73 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact702 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1501 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1502 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic39 _ _ _ _ _ Shared03.fact125 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact703 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1505 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1506 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact72 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact704 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1509 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1510 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact83 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact705 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact97 Shared03.fact891 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact706 : ¬(CompactSpace (sp54)) :=
  have _h1515 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1516 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact91 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact707 : LocallyCompactSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact96 Shared03.fact875 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact708 : ¬(PrespectralSpace (sp54)) :=
  have _h1521 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1522 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact71 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact709 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1525 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1526 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic65 _ _ _ _ _ Shared03.fact86 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact710 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1529 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1530 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact122 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1533 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1534 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared00.fact556 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact712 : ¬(Finite (sp54)) :=
  have _h1537 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1538 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact113 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact713 : ¬(Countable (sp54)) :=
  have _h1541 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1542 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic35 _ _ _ Shared03.fact106 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact714 : ¬(FirstCountableTopology (sp54)) :=
  have _h1545 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  propLogic21 _ _ Shared03.fact864 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact715 : ¬(SecondCountableTopology (sp54)) :=
  have _h1548 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  propLogic21 _ _ Shared03.fact945 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact716 : BaireSpace (sp54) :=
  have _h1551 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h1552 : Nonempty TopologyByExample.SpecRealSpace := condition693
  propLogic68 _ _ _ _ _ _ _ Shared00.fact545 Shared03.fact875 Shared03.fact877 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact717 : T0Space (sp54) :=
  propLogic6 _ _ _ Shared03.fact141 Shared03.fact914 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact718 : TopologyByExample.TDSpace (sp42) :=
  propLogic6 _ _ _ Shared02.fact1481 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact719 : ¬(T1Space (sp42)) :=
  have _h1559 : Nonempty (sp76) := condition667
  have _h1560 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1563 : Nonempty (sp76) := condition667
  have _h1564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact721 : ¬(T2Space (sp42)) :=
  have _h1567 : Nonempty (sp76) := condition667
  have _h1568 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact722 : TopologyByExample.DSpace (sp76) :=
  propLogic1 _ _ Shared02.fact1480 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp76)))
private theorem fact723 : TopologyByExample.DSpace (sp42) :=
  propLogic6 _ _ _ fact722 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact724 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic60 _ _ _ _ _ _ _ _ _ _ Shared03.fact791 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact725 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic6 _ _ _ fact724 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact726 : TopologyByExample.SoberSpace (sp42) :=
  propLogic6 _ _ _ fact75 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact727 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h1581 : Nonempty (sp76) := condition667
  have _h1582 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact57 («conditional_rule.product-alexandrov» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact728 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h1585 : Nonempty (sp76) := condition667
  have _h1586 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic39 _ _ _ _ _ fact59 («conditional_rule.product-scott-transfers» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact729 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h1589 : Nonempty (sp76) := condition667
  have _h1590 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact70 («conditional_rule.product-b-space» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact730 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h1593 : Nonempty (sp76) := condition667
  have _h1594 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact72 («conditional_rule.product-c-space» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact731 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic6 _ _ _ Shared02.fact1476 Shared03.fact978 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact732 : CompactSpace (sp76) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact733 : CompactSpace (sp42) :=
  propLogic6 _ _ _ fact732 Shared03.fact974 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact734 : LocallyCompactSpace (sp42) :=
  propLogic6 _ _ _ fact76 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact735 : ¬(PrespectralSpace (sp42)) :=
  have _h1605 : Nonempty (sp76) := condition667
  have _h1606 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact69 («conditional_rule.product-compact-open-basis» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact736 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  have _h1609 : Nonempty (sp76) := condition667
  have _h1610 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact737 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h1613 : Nonempty (sp76) := condition667
  have _h1614 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact84 («conditional_rule.product-noetherian» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact738 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1617 : Nonempty (sp76) := condition667
  have _h1618 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact68 («conditional_rule.product-zero-dimensional» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact739 : ¬(Finite (sp42)) :=
  have _h1621 : Nonempty (sp76) := condition667
  have _h1622 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact88 («conditional_rule.product-finite» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact740 : ¬(Countable (sp42)) :=
  have _h1625 : Nonempty (sp76) := condition667
  have _h1626 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ fact93 («conditional_rule.product-countable» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact741 : ¬(FirstCountableTopology (sp42)) :=
  have _h1629 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic21 _ _ fact98 («conditional_rule.product-first-countable-first-factor» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact742 : ¬(SecondCountableTopology (sp42)) :=
  have _h1632 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic21 _ _ fact101 («conditional_rule.product-second-countable-first-factor» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact743 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ Shared03.fact793 Shared03.fact792 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact744 : BaireSpace (sp76) :=
  propLogic81 _ _ fact743 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact745 : BaireSpace (sp42) :=
  have _h1639 : Nonempty (sp76) := condition667
  have _h1640 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic68 _ _ _ _ _ _ _ fact744 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact746 : T0Space (sp42) :=
  propLogic6 _ _ _ Shared02.fact1484 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp76)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact747 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic14 _ _ fact110 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact748 : ¬(T1Space (sp32)) :=
  have _h1647 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact749 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1650 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact750 : ¬(T2Space (sp32)) :=
  have _h1653 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact751 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic14 _ _ fact114 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact752 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic14 _ _ fact115 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact753 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic14 _ _ fact116 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact754 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic13 _ _ fact117 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact755 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic25 _ _ _ fact118 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact756 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic14 _ _ fact119 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact757 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic14 _ _ fact120 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact758 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic14 _ _ fact121 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact759 : ¬(CompactSpace (sp32)) :=
  propLogic14 _ _ fact122 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact760 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic14 _ _ fact123 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact761 : ¬(PrespectralSpace (sp32)) :=
  propLogic14 _ _ fact124 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact762 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic18 _ _ fact125 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact763 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic14 _ _ fact126 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact764 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1682 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact765 : ¬(Finite (sp32)) :=
  propLogic14 _ _ fact128 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact766 : ¬(Countable (sp32)) :=
  propLogic14 _ _ fact129 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact767 : ¬(FirstCountableTopology (sp32)) :=
  propLogic14 _ _ fact130 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact768 : ¬(SecondCountableTopology (sp32)) :=
  propLogic14 _ _ fact131 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact769 : BaireSpace (sp32) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact770 : T0Space (sp32) :=
  propLogic18 _ _ fact133 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact771 : TopologyByExample.TDSpace (sp50) :=
  propLogic66 _ _ _ Shared02.fact591 Shared03.fact1806 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact772 : ¬(T1Space (sp50)) :=
  propLogic12 _ _ _ Shared03.fact916 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact773 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic12 _ _ _ Shared03.fact904 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact774 : ¬(T2Space (sp50)) :=
  propLogic12 _ _ _ Shared03.fact918 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact775 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic12 _ _ _ Shared03.fact896 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact776 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic12 _ _ _ Shared03.fact903 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact777 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic12 _ _ _ Shared03.fact910 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact778 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic19 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact779 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic12 _ _ _ Shared03.fact898 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact780 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic19 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact781 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic19 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact782 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic19 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact783 : ¬(CompactSpace (sp50)) :=
  propLogic19 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact784 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic19 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact785 : ¬(PrespectralSpace (sp50)) :=
  propLogic19 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact786 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic66 _ _ _ Shared02.fact593 Shared02.fact439 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact787 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic19 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact788 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic12 _ _ _ Shared03.fact923 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact789 : ¬(Finite (sp50)) :=
  propLogic12 _ _ _ Shared03.fact899 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact790 : ¬(Countable (sp50)) :=
  propLogic12 _ _ _ Shared03.fact894 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact791 : ¬(FirstCountableTopology (sp50)) :=
  propLogic19 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact792 : ¬(SecondCountableTopology (sp50)) :=
  propLogic12 _ _ _ Shared03.fact908 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact793 : BaireSpace (sp50) :=
  propLogic66 _ _ _ Shared02.fact590 Shared03.fact872 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact794 : T0Space (sp50) :=
  propLogic66 _ _ _ Shared02.fact584 Shared03.fact902 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact795 : TopologyByExample.TDSpace (sp46) :=
  propLogic83 _ _ _ Shared02.fact591 Shared00.fact667 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact796 : ¬(T1Space (sp46)) :=
  propLogic38 _ _ _ Shared00.fact670 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact797 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic38 _ _ _ Shared00.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact798 : ¬(T2Space (sp46)) :=
  propLogic38 _ _ _ Shared00.fact671 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact799 : TopologyByExample.DSpace (sp46) :=
  propLogic83 _ _ _ Shared02.fact604 Shared00.fact657 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact800 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic38 _ _ _ Shared00.fact672 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact801 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic38 _ _ _ Shared00.fact665 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact802 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic35 _ _ _ Shared02.fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact803 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact804 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact805 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact806 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact807 : ¬(CompactSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact808 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact809 : ¬(PrespectralSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact810 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic83 _ _ _ Shared02.fact593 Shared00.fact649 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact811 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact812 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact813 : ¬(Finite (sp46)) :=
  propLogic35 _ _ _ Shared02.fact606 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact814 : ¬(Countable (sp46)) :=
  propLogic35 _ _ _ Shared02.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact815 : ¬(FirstCountableTopology (sp46)) :=
  propLogic35 _ _ _ Shared02.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact816 : ¬(SecondCountableTopology (sp46)) :=
  propLogic35 _ _ _ Shared02.fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact817 : BaireSpace (sp46) :=
  propLogic83 _ _ _ Shared02.fact590 Shared00.fact646 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact818 : T0Space (sp46) :=
  propLogic83 _ _ _ Shared02.fact584 Shared00.fact669 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact819 : TopologyByExample.TDSpace (sp75) :=
  propLogic66 _ _ _ Shared02.fact591 Shared03.fact436 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact820 : T1Space (sp75) :=
  propLogic66 _ _ _ Shared02.fact577 Shared03.fact417 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact821 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact435 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact822 : ¬(T2Space (sp75)) :=
  propLogic12 _ _ _ Shared03.fact439 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact823 : TopologyByExample.DSpace (sp75) :=
  propLogic66 _ _ _ Shared02.fact604 Shared03.fact418 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact824 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact419 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact420 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic12 _ _ _ Shared03.fact416 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact437 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact422 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact421 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact830 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic19 _ _ _ Shared02.fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact831 : ¬(CompactSpace (sp75)) :=
  propLogic19 _ _ _ Shared02.fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact832 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic19 _ _ _ Shared02.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact833 : ¬(PrespectralSpace (sp75)) :=
  propLogic19 _ _ _ Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact834 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic66 _ _ _ Shared02.fact593 Shared03.fact425 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic19 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact441 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact837 : ¬(Finite (sp75)) :=
  propLogic12 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact838 : ¬(Countable (sp75)) :=
  propLogic12 _ _ _ Shared03.fact432 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact839 : ¬(FirstCountableTopology (sp75)) :=
  propLogic12 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact840 : ¬(SecondCountableTopology (sp75)) :=
  propLogic12 _ _ _ Shared03.fact433 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact841 : BaireSpace (sp75) :=
  propLogic66 _ _ _ Shared02.fact590 Shared03.fact423 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact842 : T0Space (sp75) :=
  propLogic66 _ _ _ Shared02.fact584 Shared03.fact438 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact843 : TopologyByExample.TDSpace (sp69) :=
  propLogic29 _ _ Shared02.fact591 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact844 : ¬(T1Space (sp69)) :=
  have _h1843 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact845 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h1846 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact846 : ¬(T2Space (sp69)) :=
  have _h1849 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact847 : TopologyByExample.DSpace (sp69) :=
  propLogic29 _ _ Shared02.fact604 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact848 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic29 _ _ Shared02.fact612 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact849 : TopologyByExample.SoberSpace (sp69) :=
  propLogic29 _ _ Shared02.fact596 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact850 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic21 _ _ Shared02.fact581 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.MisraE0)))
private theorem fact851 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic122 _ _ _ Shared02.fact610 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact852 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic27 _ _ Shared02.fact589 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact853 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic27 _ _ Shared02.fact592 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact854 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic27 _ _ Shared02.fact600 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact855 : ¬(CompactSpace (sp69)) :=
  propLogic27 _ _ Shared02.fact595 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact856 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic27 _ _ Shared02.fact599 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact857 : ¬(PrespectralSpace (sp69)) :=
  propLogic27 _ _ Shared02.fact588 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact858 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic29 _ _ Shared02.fact593 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact859 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic27 _ _ Shared02.fact609 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact860 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h1878 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact861 : ¬(Finite (sp69)) :=
  propLogic27 _ _ Shared02.fact606 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact862 : ¬(Countable (sp69)) :=
  propLogic27 _ _ Shared02.fact603 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact863 : ¬(FirstCountableTopology (sp69)) :=
  propLogic27 _ _ Shared02.fact608 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact864 : ¬(SecondCountableTopology (sp69)) :=
  propLogic27 _ _ Shared02.fact611 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact865 : BaireSpace (sp69) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact866 : T0Space (sp69) :=
  propLogic29 _ _ Shared02.fact584 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact867 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic27 _ _ fact206 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact868 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic27 _ _ fact212 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact869 : ¬(T1Space (sp10)) :=
  propLogic23 _ _ fact868 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp10)))
private theorem fact870 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic27 _ _ fact213 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp10)))
private theorem fact872 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact873 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have _h1907 : Nonempty (sp66) := condition208
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact874 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic21 _ _ fact873 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact875 : ¬(T2Space (sp10)) :=
  propLogic31 _ _ _ fact872 fact874 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact876 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic27 _ _ fact214 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact877 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic21 _ _ fact215 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact878 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic122 _ _ _ fact216 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact879 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic27 _ _ fact217 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact880 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic27 _ _ fact218 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact881 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic27 _ _ fact219 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact882 : CompactSpace (sp10) :=
  propLogic29 _ _ fact220 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact883 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic27 _ _ fact221 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact884 : ¬(PrespectralSpace (sp10)) :=
  propLogic27 _ _ fact222 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact885 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic29 _ _ fact223 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic27 _ _ fact224 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact887 : LocallyPathConnectedSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp34)))
private theorem fact888 : LocallyConnectedSpace (sp10) :=
  propLogic1 _ _ fact887 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact889 : CountablyCompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp66)))
private theorem fact890 : CountablyCompactSpace (sp10) :=
  propLogic29 _ _ fact889 («conditional_rule.closed-extension-countably-compact» (X := (sp34)))
private theorem fact891 : ¬(FirstCountableTopology (sp10)) :=
  propLogic27 _ _ fact228 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact892 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic43 _ _ _ fact890 fact891 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic43 _ _ _ fact888 fact892 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact894 : ¬(Finite (sp10)) :=
  propLogic27 _ _ fact226 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact895 : ¬(Countable (sp10)) :=
  propLogic27 _ _ fact227 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact896 : ¬(SecondCountableTopology (sp10)) :=
  propLogic27 _ _ fact229 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact897 : BaireSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact898 : T0Space (sp10) :=
  propLogic29 _ _ fact231 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact899 : TopologyByExample.TDSpace (sp49) :=
  propLogic18 _ _ fact819 («conditional_rule.open-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition900 : Nonempty (sp75) := by
  have h1961 : Nonempty TopologyByExample.MisraE0 := condition207
  let : Nonempty TopologyByExample.MisraE0 := h1961
  have h1960 : Nonempty (sp75) := inferInstance
  exact h1960
private theorem fact901 : ¬(T1Space (sp49)) :=
  have _h1962 : Nonempty (sp75) := condition900
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp75)))
private theorem fact902 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h1965 : Nonempty (sp75) := condition900
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp75)))
private theorem fact903 : ¬(T2Space (sp49)) :=
  have _h1968 : Nonempty (sp75) := condition900
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp75)))
private theorem fact904 : TopologyByExample.DSpace (sp49) :=
  propLogic18 _ _ fact823 («conditional_rule.open-extension-d-space» (X := (sp75)))
private theorem fact905 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic14 _ _ fact824 («conditional_rule.open-extension-well-filtered» (X := (sp75)))
private theorem fact906 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic14 _ _ fact825 («conditional_rule.open-extension-sober» (X := (sp75)))
private theorem fact907 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic14 _ _ fact826 («conditional_rule.open-extension-alexandrov» (X := (sp75)))
private theorem fact908 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic14 _ _ fact827 («conditional_rule.open-extension-scott» (X := (sp75)))
private theorem fact909 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic14 _ _ fact828 («conditional_rule.open-extension-b-space» (X := (sp75)))
private theorem fact910 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic14 _ _ fact829 («conditional_rule.open-extension-c-space» (X := (sp75)))
private theorem fact911 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic14 _ _ fact830 («conditional_rule.open-extension-core-compact» (X := (sp75)))
private theorem fact912 : CompactSpace (sp49) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp75)))
private theorem fact913 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic14 _ _ fact832 («conditional_rule.open-extension-locally-compact» (X := (sp75)))
private theorem fact914 : ¬(PrespectralSpace (sp49)) :=
  propLogic14 _ _ fact833 («conditional_rule.open-extension-compact-open-basis» (X := (sp75)))
private theorem fact915 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic18 _ _ fact834 («conditional_rule.open-extension-coherent» (X := (sp75)))
private theorem fact916 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic14 _ _ fact835 («conditional_rule.open-extension-noetherian» (X := (sp75)))
private theorem fact917 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h1997 : Nonempty (sp75) := condition900
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact918 : ¬(Finite (sp49)) :=
  propLogic14 _ _ fact837 («conditional_rule.open-extension-finite» (X := (sp75)))
private theorem fact919 : ¬(Countable (sp49)) :=
  propLogic14 _ _ fact838 («conditional_rule.open-extension-countable» (X := (sp75)))
private theorem fact920 : ¬(FirstCountableTopology (sp49)) :=
  propLogic14 _ _ fact839 («conditional_rule.open-extension-first-countable» (X := (sp75)))
private theorem fact921 : ¬(SecondCountableTopology (sp49)) :=
  propLogic14 _ _ fact840 («conditional_rule.open-extension-second-countable» (X := (sp75)))
private theorem fact922 : BaireSpace (sp49) :=
  propLogic18 _ _ fact841 («conditional_rule.open-extension-baire» (X := (sp75)))
private theorem fact923 : T0Space (sp49) :=
  propLogic18 _ _ fact842 («conditional_rule.open-extension-t0» (X := (sp75)))
private theorem fact924 : TopologyByExample.TDSpace (sp72) :=
  propLogic18 _ _ Shared02.fact591 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact925 : ¬(T1Space (sp72)) :=
  have _h2014 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact926 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h2017 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact927 : ¬(T2Space (sp72)) :=
  have _h2020 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact928 : TopologyByExample.DSpace (sp72) :=
  propLogic18 _ _ Shared02.fact604 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact929 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic18 _ _ Shared02.fact612 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact930 : TopologyByExample.SoberSpace (sp72) :=
  propLogic18 _ _ Shared02.fact596 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact931 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic14 _ _ Shared02.fact581 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact932 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic14 _ _ Shared02.fact610 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact933 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact589 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact934 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact592 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact935 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact600 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact936 : CompactSpace (sp72) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact937 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact599 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact938 : ¬(PrespectralSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact588 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact939 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic18 _ _ Shared02.fact593 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact940 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact609 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact941 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h2049 : Nonempty TopologyByExample.MisraE0 := condition207
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact942 : ¬(Finite (sp72)) :=
  propLogic14 _ _ Shared02.fact606 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact943 : ¬(Countable (sp72)) :=
  propLogic14 _ _ Shared02.fact603 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact944 : ¬(FirstCountableTopology (sp72)) :=
  propLogic14 _ _ Shared02.fact608 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact945 : ¬(SecondCountableTopology (sp72)) :=
  propLogic14 _ _ Shared02.fact611 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact946 : BaireSpace (sp72) :=
  propLogic18 _ _ Shared02.fact590 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact947 : T0Space (sp72) :=
  propLogic18 _ _ Shared02.fact584 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact948 : TopologyByExample.TDSpace (sp58) :=
  propLogic18 _ _ Shared02.fact1481 («conditional_rule.open-extension-t-d» (X := (sp76)))
private theorem fact949 : ¬(T1Space (sp58)) :=
  have _h2066 : Nonempty (sp76) := condition667
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact950 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2069 : Nonempty (sp76) := condition667
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact951 : ¬(T2Space (sp58)) :=
  have _h2072 : Nonempty (sp76) := condition667
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact952 : TopologyByExample.DSpace (sp58) :=
  propLogic18 _ _ fact722 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact953 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic18 _ _ fact724 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact954 : TopologyByExample.SoberSpace (sp58) :=
  propLogic18 _ _ fact75 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact955 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic14 _ _ fact57 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact956 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic14 _ _ fact59 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact957 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic14 _ _ fact70 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact958 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic14 _ _ fact72 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact959 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic18 _ _ Shared02.fact1476 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact960 : CompactSpace (sp58) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact961 : LocallyCompactSpace (sp58) :=
  propLogic18 _ _ fact76 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact962 : ¬(PrespectralSpace (sp58)) :=
  propLogic14 _ _ fact69 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact963 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic56 _ _ _ _ _ _ _ _ _ _ Shared03.fact791 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact964 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic18 _ _ fact963 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact965 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic14 _ _ fact84 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact966 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2103 : Nonempty (sp76) := condition667
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact967 : ¬(Finite (sp58)) :=
  propLogic14 _ _ fact88 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact968 : ¬(Countable (sp58)) :=
  propLogic14 _ _ fact93 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact969 : ¬(FirstCountableTopology (sp58)) :=
  propLogic14 _ _ fact98 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact970 : ¬(SecondCountableTopology (sp58)) :=
  propLogic14 _ _ fact101 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact971 : BaireSpace (sp58) :=
  propLogic18 _ _ fact744 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact972 : T0Space (sp58) :=
  propLogic18 _ _ Shared02.fact1484 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact973 : T2Space (sp76) :=
  propLogic136 _ _ _ Shared03.fact791 Shared03.fact792 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact974 : TopologyByExample.TDSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact593 Shared03.fact1587 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact975 : T1Space (sp61) :=
  propLogic66 _ _ _ Shared03.fact1228 Shared03.fact1561 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact976 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact977 : ¬(T2Space (sp61)) :=
  propLogic12 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact978 : TopologyByExample.DSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact588 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact979 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact595 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact980 : TopologyByExample.SoberSpace (sp61) :=
  propLogic66 _ _ _ Shared03.fact1218 Shared01.fact683 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact981 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic19 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact982 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic19 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact983 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic19 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact984 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic19 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact985 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic19 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact986 : ¬(CompactSpace (sp61)) :=
  propLogic19 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact987 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic19 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact988 : ¬(PrespectralSpace (sp61)) :=
  propLogic19 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact989 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact580 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact990 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic19 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact991 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic12 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact992 : ¬(Finite (sp61)) :=
  propLogic19 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact993 : Countable (sp61) :=
  propLogic66 _ _ _ Shared03.fact1223 Shared01.fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact994 : ¬(FirstCountableTopology (sp61)) :=
  propLogic12 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact995 : ¬(SecondCountableTopology (sp61)) :=
  propLogic12 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact996 : BaireSpace (sp61) :=
  propLogic66 _ _ _ Shared03.fact1203 Shared01.fact660 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact997 : T0Space (sp61) :=
  propLogic66 _ _ _ Shared03.fact1250 Shared03.fact1591 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact998 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic14 _ _ fact257 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact999 : ¬(T1Space (sp6)) :=
  have _h2170 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact1000 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2173 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact1001 : ¬(T2Space (sp6)) :=
  have _h2176 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact1002 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic14 _ _ fact261 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1003 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic14 _ _ fact262 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1004 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic14 _ _ fact263 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1005 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic13 _ _ fact264 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1006 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic25 _ _ _ fact265 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1007 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic14 _ _ fact266 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1008 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic14 _ _ fact267 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1009 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic18 _ _ fact268 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1010 : ¬(CompactSpace (sp6)) :=
  propLogic14 _ _ fact269 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1011 : LocallyCompactSpace (sp6) :=
  propLogic18 _ _ fact270 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1012 : ¬(PrespectralSpace (sp6)) :=
  propLogic14 _ _ fact271 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1013 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic14 _ _ fact272 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1014 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic14 _ _ fact273 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1015 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2205 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1016 : ¬(Finite (sp6)) :=
  propLogic14 _ _ fact275 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1017 : ¬(Countable (sp6)) :=
  propLogic14 _ _ fact276 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1018 : FirstCountableTopology (sp6) :=
  propLogic18 _ _ fact277 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1019 : ¬(SecondCountableTopology (sp6)) :=
  propLogic14 _ _ fact278 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1020 : BaireSpace (sp6) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1021 : T0Space (sp6) :=
  propLogic18 _ _ fact280 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1022 : TopologyByExample.TDSpace (sp11) :=
  propLogic18 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1023 : Nonempty (sp36) := by
  have h2223 : Nonempty TopologyByExample.LongRay := condition347
  let : Nonempty TopologyByExample.LongRay := h2223
  have h2222 : Nonempty (sp36) := inferInstance
  exact h2222
private theorem fact1024 : ¬(T1Space (sp11)) :=
  have _h2224 : Nonempty (sp36) := condition1023
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1025 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2227 : Nonempty (sp36) := condition1023
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1026 : ¬(T2Space (sp11)) :=
  have _h2230 : Nonempty (sp36) := condition1023
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1027 : TopologyByExample.DSpace (sp11) :=
  propLogic18 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1028 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ fact327 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1029 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ fact328 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1030 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic13 _ _ fact329 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1031 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic25 _ _ _ fact330 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1032 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ fact331 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1033 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ fact332 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1034 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic18 _ _ fact333 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1035 : ¬(CompactSpace (sp11)) :=
  propLogic14 _ _ fact334 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1036 : LocallyCompactSpace (sp11) :=
  propLogic18 _ _ fact335 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1037 : ¬(PrespectralSpace (sp11)) :=
  propLogic14 _ _ fact336 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1038 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic14 _ _ fact337 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1039 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ fact338 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1040 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2259 : Nonempty (sp36) := condition1023
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1041 : ¬(Finite (sp11)) :=
  propLogic14 _ _ fact340 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1042 : ¬(Countable (sp11)) :=
  propLogic14 _ _ fact341 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1043 : FirstCountableTopology (sp11) :=
  propLogic18 _ _ fact342 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1044 : ¬(SecondCountableTopology (sp11)) :=
  propLogic14 _ _ fact343 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1045 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1046 : T0Space (sp11) :=
  propLogic18 _ _ fact345 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1047 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1090 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1048 : ¬(T1Space (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1093 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1049 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1081 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1050 : ¬(T2Space (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1095 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1051 : TopologyByExample.DSpace (sp30) :=
  propLogic66 _ _ _ fact301 Shared03.fact1076 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1052 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic0 _ _ Shared01.fact608 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1053 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic66 _ _ _ fact1052 Shared03.fact1097 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1054 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic1 _ _ Shared03.fact1392 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1055 : TopologyByExample.SoberSpace (sp30) :=
  propLogic66 _ _ _ fact1054 Shared03.fact1089 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1056 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1057 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1058 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1059 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1060 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact1396 Shared03.fact1070 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1061 : ¬(CompactSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1062 : LocallyCompactSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact1395 Shared03.fact1082 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1063 : ¬(PrespectralSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1064 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1066 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1065 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1066 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1067 : ¬(Finite (sp30)) :=
  propLogic19 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1068 : ¬(Countable (sp30)) :=
  propLogic19 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : FirstCountableTopology (sp30) :=
  propLogic66 _ _ _ Shared03.fact1405 Shared03.fact1079 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1070 : ¬(SecondCountableTopology (sp30)) :=
  propLogic19 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact1072 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1073 : BaireSpace TopologyByExample.LongRay :=
  propLogic6 _ _ _ fact1072 Shared03.fact1394 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1074 : BaireSpace (sp30) :=
  propLogic66 _ _ _ fact1073 Shared03.fact1060 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1075 : T0Space (sp30) :=
  propLogic66 _ _ _ Shared03.fact1414 Shared03.fact1091 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1076 : TopologyByExample.TDSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact1411 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1077 : ¬(T1Space (sp55)) :=
  have _h2332 : Nonempty TopologyByExample.LongRay := condition347
  have _h2333 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2336 : Nonempty TopologyByExample.LongRay := condition347
  have _h2337 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1079 : ¬(T2Space (sp55)) :=
  have _h2340 : Nonempty TopologyByExample.LongRay := condition347
  have _h2341 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1080 : TopologyByExample.DSpace (sp55) :=
  propLogic6 _ _ _ fact301 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1081 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic6 _ _ _ fact1052 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1082 : TopologyByExample.SoberSpace (sp55) :=
  propLogic6 _ _ _ fact1054 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2350 : Nonempty TopologyByExample.LongRay := condition347
  have _h2351 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact607 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2354 : Nonempty TopologyByExample.LongRay := condition347
  have _h2355 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic39 _ _ _ _ _ Shared01.fact629 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2358 : Nonempty TopologyByExample.LongRay := condition347
  have _h2359 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact614 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1086 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2362 : Nonempty TopologyByExample.LongRay := condition347
  have _h2363 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact616 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1087 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact1396 Shared03.fact978 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1088 : ¬(CompactSpace (sp55)) :=
  have _h2368 : Nonempty TopologyByExample.LongRay := condition347
  have _h2369 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact618 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1089 : LocallyCompactSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact1395 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1090 : ¬(PrespectralSpace (sp55)) :=
  have _h2374 : Nonempty TopologyByExample.LongRay := condition347
  have _h2375 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact613 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1091 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2378 : Nonempty TopologyByExample.LongRay := condition347
  have _h2379 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2382 : Nonempty TopologyByExample.LongRay := condition347
  have _h2383 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact628 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2386 : Nonempty TopologyByExample.LongRay := condition347
  have _h2387 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact612 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1094 : ¬(Finite (sp55)) :=
  have _h2390 : Nonempty TopologyByExample.LongRay := condition347
  have _h2391 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared01.fact626 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1095 : ¬(Countable (sp55)) :=
  have _h2394 : Nonempty TopologyByExample.LongRay := condition347
  have _h2395 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared03.fact1401 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1096 : FirstCountableTopology (sp55) :=
  propLogic6 _ _ _ Shared03.fact1405 Shared03.fact983 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1097 : ¬(SecondCountableTopology (sp55)) :=
  have _h2400 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic21 _ _ Shared03.fact1408 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1098 : BaireSpace (sp55) :=
  have _h2403 : Nonempty TopologyByExample.LongRay := condition347
  have _h2404 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic68 _ _ _ _ _ _ _ fact1073 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1099 : T0Space (sp55) :=
  propLogic6 _ _ _ Shared03.fact1414 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1100 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic27 _ _ fact346 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1101 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic27 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1102 : ¬(T1Space (sp2)) :=
  propLogic23 _ _ fact1101 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1103 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic27 _ _ fact363 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1104 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic23 _ _ fact1103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1105 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1106 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h2423 : Nonempty (sp20) := condition348
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp20)))
private theorem fact1107 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic21 _ _ fact1106 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1108 : ¬(T2Space (sp2)) :=
  propLogic31 _ _ _ fact1105 fact1107 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1109 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic27 _ _ fact353 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1110 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic27 _ _ fact354 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1111 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic21 _ _ fact355 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1112 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic122 _ _ _ fact356 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic27 _ _ fact357 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1114 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic27 _ _ fact358 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1115 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic29 _ _ fact359 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1116 : CompactSpace (sp2) :=
  propLogic29 _ _ fact360 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1117 : LocallyCompactSpace (sp2) :=
  propLogic29 _ _ fact361 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1118 : ¬(PrespectralSpace (sp2)) :=
  propLogic27 _ _ fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1119 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic27 _ _ fact364 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1120 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic31 _ _ _ fact1117 fact1118 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp2)))
private theorem fact1121 : ¬(Finite (sp2)) :=
  propLogic27 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1122 : ¬(Countable (sp2)) :=
  propLogic27 _ _ fact367 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1123 : FirstCountableTopology (sp2) :=
  propLogic29 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1124 : ¬(SecondCountableTopology (sp2)) :=
  propLogic27 _ _ fact369 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1125 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1126 : T0Space (sp2) :=
  propLogic29 _ _ fact371 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1127 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic14 _ _ fact372 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1128 : ¬(T1Space (sp31)) :=
  have _h2466 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1129 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2469 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1130 : ¬(T2Space (sp31)) :=
  have _h2472 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1131 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic14 _ _ fact376 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1132 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic14 _ _ fact377 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1133 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic14 _ _ fact378 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1134 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic13 _ _ fact379 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1135 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic25 _ _ _ fact380 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1136 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic14 _ _ fact381 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1137 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic14 _ _ fact382 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1138 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic18 _ _ fact383 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1139 : ¬(CompactSpace (sp31)) :=
  propLogic14 _ _ fact384 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1140 : LocallyCompactSpace (sp31) :=
  propLogic18 _ _ fact385 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1141 : ¬(PrespectralSpace (sp31)) :=
  propLogic14 _ _ fact386 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1142 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic18 _ _ fact387 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1143 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic14 _ _ fact388 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1144 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2501 : Nonempty (sp65) := condition469
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1145 : ¬(Finite (sp31)) :=
  propLogic14 _ _ fact390 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1146 : ¬(Countable (sp31)) :=
  propLogic14 _ _ fact391 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1147 : FirstCountableTopology (sp31) :=
  propLogic18 _ _ fact392 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1148 : ¬(SecondCountableTopology (sp31)) :=
  propLogic14 _ _ fact393 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1149 : BaireSpace (sp31) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1150 : T0Space (sp31) :=
  propLogic18 _ _ fact395 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1151 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic14 _ _ fact396 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1152 : Nonempty (sp41) := by
  have h2519 : Nonempty TopologyByExample.LongRay := condition347
  let : Nonempty TopologyByExample.LongRay := h2519
  have h2518 : Nonempty (sp41) := inferInstance
  exact h2518
private theorem fact1153 : ¬(T1Space (sp14)) :=
  have _h2520 : Nonempty (sp41) := condition1152
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1154 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2523 : Nonempty (sp41) := condition1152
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1155 : ¬(T2Space (sp14)) :=
  have _h2526 : Nonempty (sp41) := condition1152
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1156 : TopologyByExample.DSpace (sp14) :=
  propLogic18 _ _ fact400 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1157 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic14 _ _ fact401 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1158 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic14 _ _ fact402 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1159 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic13 _ _ fact403 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1160 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic25 _ _ _ fact404 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1161 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic14 _ _ fact405 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1162 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic14 _ _ fact406 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1163 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic18 _ _ fact407 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1164 : ¬(CompactSpace (sp14)) :=
  propLogic14 _ _ fact408 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1165 : LocallyCompactSpace (sp14) :=
  propLogic18 _ _ fact409 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1166 : ¬(PrespectralSpace (sp14)) :=
  propLogic14 _ _ fact410 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1167 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic18 _ _ fact411 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1168 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic14 _ _ fact412 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1169 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2555 : Nonempty (sp41) := condition1152
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1170 : ¬(Finite (sp14)) :=
  propLogic14 _ _ fact414 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1171 : ¬(Countable (sp14)) :=
  propLogic14 _ _ fact415 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1172 : FirstCountableTopology (sp14) :=
  propLogic18 _ _ fact416 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1173 : ¬(SecondCountableTopology (sp14)) :=
  propLogic14 _ _ fact417 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1174 : BaireSpace (sp14) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1175 : T0Space (sp14) :=
  propLogic18 _ _ fact419 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1176 : TopologyByExample.TDSpace (sp43) :=
  propLogic18 _ _ fact444 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1177 : ¬(T1Space (sp43)) :=
  have _h2572 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1178 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2575 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1179 : ¬(T2Space (sp43)) :=
  have _h2578 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1180 : TopologyByExample.DSpace (sp43) :=
  propLogic18 _ _ fact448 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1181 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic14 _ _ fact449 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1182 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic14 _ _ fact450 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1183 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic13 _ _ fact451 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1184 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic25 _ _ _ fact452 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1185 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic14 _ _ fact453 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1186 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic14 _ _ fact454 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1187 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic18 _ _ fact455 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1188 : ¬(CompactSpace (sp43)) :=
  propLogic14 _ _ fact456 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1189 : LocallyCompactSpace (sp43) :=
  propLogic18 _ _ fact457 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1190 : ¬(PrespectralSpace (sp43)) :=
  propLogic14 _ _ fact458 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1191 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic18 _ _ fact459 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1192 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic14 _ _ fact460 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1193 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2607 : Nonempty (sp73) := condition494
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1194 : ¬(Finite (sp43)) :=
  propLogic14 _ _ fact462 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1195 : ¬(Countable (sp43)) :=
  propLogic14 _ _ fact463 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1196 : FirstCountableTopology (sp43) :=
  propLogic18 _ _ fact464 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1197 : ¬(SecondCountableTopology (sp43)) :=
  propLogic14 _ _ fact465 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1198 : BaireSpace (sp43) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1199 : T0Space (sp43) :=
  propLogic18 _ _ fact467 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1200 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic38 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1201 : ¬(T1Space (sp64)) :=
  propLogic38 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1202 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic38 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1203 : ¬(T2Space (sp64)) :=
  propLogic38 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1204 : TopologyByExample.DSpace (sp64) :=
  propLogic83 _ _ _ fact301 Shared03.fact219 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1205 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic83 _ _ _ fact1052 Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1206 : TopologyByExample.SoberSpace (sp64) :=
  propLogic83 _ _ _ fact1054 Shared03.fact1058 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1207 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic35 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1208 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic35 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1209 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic35 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1210 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic35 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1211 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact1396 Shared03.fact210 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1212 : ¬(CompactSpace (sp64)) :=
  propLogic35 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1213 : LocallyCompactSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact1395 Shared03.fact209 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1214 : ¬(PrespectralSpace (sp64)) :=
  propLogic35 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1215 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic83 _ _ _ Shared01.fact617 Shared03.fact1423 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1216 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic35 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1217 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic35 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1218 : ¬(Finite (sp64)) :=
  propLogic35 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1219 : ¬(Countable (sp64)) :=
  propLogic35 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1220 : FirstCountableTopology (sp64) :=
  propLogic83 _ _ _ Shared03.fact1405 Shared03.fact229 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1221 : ¬(SecondCountableTopology (sp64)) :=
  propLogic35 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1222 : BaireSpace (sp64) :=
  propLogic83 _ _ _ fact1073 Shared02.fact1487 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1223 : T0Space (sp64) :=
  propLogic83 _ _ _ Shared03.fact1414 Shared03.fact254 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1224 : TopologyByExample.TDSpace (sp68) :=
  propLogic29 _ _ Shared03.fact1411 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1225 : ¬(T1Space (sp68)) :=
  have _h2672 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1226 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h2675 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1227 : ¬(T2Space (sp68)) :=
  have _h2678 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1228 : TopologyByExample.DSpace (sp68) :=
  propLogic29 _ _ fact301 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1229 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic29 _ _ fact1052 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1230 : TopologyByExample.SoberSpace (sp68) :=
  propLogic29 _ _ fact1054 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1231 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic21 _ _ Shared01.fact607 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1232 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic122 _ _ _ Shared01.fact629 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1233 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic27 _ _ Shared01.fact614 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1234 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic27 _ _ Shared01.fact616 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1235 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic29 _ _ Shared03.fact1396 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1236 : ¬(CompactSpace (sp68)) :=
  propLogic27 _ _ Shared01.fact618 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1237 : LocallyCompactSpace (sp68) :=
  propLogic29 _ _ Shared03.fact1395 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1238 : ¬(PrespectralSpace (sp68)) :=
  propLogic27 _ _ Shared01.fact613 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1239 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic29 _ _ Shared01.fact617 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1240 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic27 _ _ Shared01.fact628 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1241 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h2707 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1242 : ¬(Finite (sp68)) :=
  propLogic27 _ _ Shared01.fact626 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1243 : ¬(Countable (sp68)) :=
  propLogic27 _ _ Shared03.fact1401 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1244 : FirstCountableTopology (sp68) :=
  propLogic29 _ _ Shared03.fact1405 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1245 : ¬(SecondCountableTopology (sp68)) :=
  propLogic27 _ _ Shared03.fact1408 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1246 : BaireSpace (sp68) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1247 : T0Space (sp68) :=
  propLogic29 _ _ Shared03.fact1414 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1248 : TopologyByExample.TDSpace (sp71) :=
  propLogic18 _ _ Shared03.fact1411 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1249 : ¬(T1Space (sp71)) :=
  have _h2724 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1250 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h2727 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1251 : ¬(T2Space (sp71)) :=
  have _h2730 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1252 : TopologyByExample.DSpace (sp71) :=
  propLogic18 _ _ fact301 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1253 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic18 _ _ fact1052 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1254 : TopologyByExample.SoberSpace (sp71) :=
  propLogic18 _ _ fact1054 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1255 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic14 _ _ Shared01.fact607 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1256 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic14 _ _ Shared01.fact629 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1257 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic14 _ _ Shared01.fact614 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1258 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic14 _ _ Shared01.fact616 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1259 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic18 _ _ Shared03.fact1396 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1260 : CompactSpace (sp71) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1261 : LocallyCompactSpace (sp71) :=
  propLogic18 _ _ Shared03.fact1395 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1262 : ¬(PrespectralSpace (sp71)) :=
  propLogic14 _ _ Shared01.fact613 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1263 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic18 _ _ Shared01.fact617 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1264 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic14 _ _ Shared01.fact628 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1265 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h2759 : Nonempty TopologyByExample.LongRay := condition347
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1266 : ¬(Finite (sp71)) :=
  propLogic14 _ _ Shared01.fact626 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1267 : ¬(Countable (sp71)) :=
  propLogic14 _ _ Shared03.fact1401 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1268 : FirstCountableTopology (sp71) :=
  propLogic18 _ _ Shared03.fact1405 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1269 : ¬(SecondCountableTopology (sp71)) :=
  propLogic14 _ _ Shared03.fact1408 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1270 : BaireSpace (sp71) :=
  propLogic18 _ _ fact1073 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1271 : T0Space (sp71) :=
  propLogic18 _ _ Shared03.fact1414 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1272 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
private theorem fact1273 : T2Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1272 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
private theorem fact1274 : T1Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1273 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
private theorem fact1275 : TopologyByExample.TDSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1274 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MichaelLine)))
private theorem fact1276 : TopologyByExample.KCSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1273 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MichaelLine)))
private theorem fact1277 : TopologyByExample.DSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1274 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1278 : TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact1276 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MichaelLine)))
private theorem fact1279 : TopologyByExample.SoberSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1273 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MichaelLine)))
private theorem fact1280 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
private theorem fact1281 : ¬(LocallyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1280 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1282 : ¬(AlexandrovDiscrete TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1281 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine) :=
  propLogic7 _ _ _ fact1275 fact1282 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MichaelLine)))
private theorem fact1284 : ¬(TopologyByExample.CSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1281 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1285 : ¬(TopologyByExample.BSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1284 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1286 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine) :=
  propLogic33 _ _ _ fact1279 fact1281 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1287 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1280 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1288 : ¬(PrespectralSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1281 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1289 : TopologyByExample.CoherentSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1276 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1290 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine) :=
  propLogic23 _ _ fact1287 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1291 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
private theorem fact1292 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) := TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
private theorem fact1293 : ¬(Finite TopologyByExample.MichaelLine) :=
  propLogic23 _ _ fact1292 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.MichaelLine)))
private theorem fact1294 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
private theorem fact1295 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic23 _ _ fact1294 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1296 : ¬(Countable TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1295 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact1297 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
private theorem fact1298 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic23 _ _ fact1295 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact1299 : BaireSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instBaireSpace
private theorem fact1300 : T0Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1274 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
private theorem fact1301 : TopologyByExample.TDSpace (sp57) :=
  propLogic17 _ _ _ Shared00.fact593 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1302 : T1Space (sp57) :=
  propLogic17 _ _ _ Shared03.fact1228 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1303 : Nonempty TopologyByExample.MetricFan := by
  have h2822 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2822
private theorem fact1304 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2823 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2824 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic76 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1305 : ¬(T2Space (sp57)) :=
  have _h2827 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2828 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1306 : TopologyByExample.DSpace (sp57) :=
  propLogic17 _ _ _ Shared00.fact588 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1307 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic17 _ _ _ Shared00.fact595 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1308 : TopologyByExample.SoberSpace (sp57) :=
  propLogic17 _ _ _ Shared03.fact1218 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1309 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h2837 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2838 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1310 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h2841 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2842 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic24 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1311 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h2845 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2846 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1312 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h2849 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2850 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1313 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  have _h2853 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2854 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic19 _ _ _ Shared03.fact1219 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1314 : ¬(CompactSpace (sp57)) :=
  have _h2857 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2858 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic19 _ _ _ Shared00.fact582 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1315 : ¬(LocallyCompactSpace (sp57)) :=
  have _h2861 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2862 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic125 _ _ _ Shared03.fact1212 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1316 : ¬(PrespectralSpace (sp57)) :=
  have _h2865 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2866 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic19 _ _ _ Shared03.fact1213 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1317 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h2869 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2870 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic72 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1318 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h2873 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2874 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1319 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2877 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2878 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1320 : ¬(Finite (sp57)) :=
  have _h2881 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2882 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1321 : ¬(Countable (sp57)) :=
  have _h2885 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2886 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic12 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : FirstCountableTopology (sp57) :=
  propLogic17 _ _ _ Shared03.fact1233 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic46 _ _ _ Shared03.fact1223 Shared03.fact1233 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1324 : SecondCountableTopology (sp57) :=
  propLogic17 _ _ _ fact1323 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : BaireSpace (sp57) :=
  have _h2895 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h2896 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  propLogic71 _ _ _ _ _ _ _ Shared03.fact1203 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : T0Space (sp57) :=
  propLogic17 _ _ _ Shared03.fact1250 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : TopologyByExample.TDSpace (sp21) :=
  propLogic18 _ _ fact1301 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1328 : Nonempty (sp57) := by
  have h2904 : Nonempty TopologyByExample.MetricFan := condition1303
  let : Nonempty TopologyByExample.MetricFan := h2904
  have h2905 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition618
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2905
  have h2903 : Nonempty (sp57) := inferInstance
  exact h2903
private theorem fact1329 : ¬(T1Space (sp21)) :=
  have _h2906 : Nonempty (sp57) := condition1328
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1330 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2909 : Nonempty (sp57) := condition1328
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1331 : ¬(T2Space (sp21)) :=
  have _h2912 : Nonempty (sp57) := condition1328
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1332 : TopologyByExample.DSpace (sp21) :=
  propLogic18 _ _ fact1306 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1333 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic18 _ _ fact1307 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1334 : TopologyByExample.SoberSpace (sp21) :=
  propLogic18 _ _ fact1308 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1335 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic14 _ _ fact1309 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1336 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic14 _ _ fact1310 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1337 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic14 _ _ fact1311 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1338 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic14 _ _ fact1312 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1339 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic14 _ _ fact1313 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1340 : CompactSpace (sp21) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1341 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic14 _ _ fact1315 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1342 : ¬(PrespectralSpace (sp21)) :=
  propLogic14 _ _ fact1316 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1343 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic14 _ _ fact1317 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1344 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic14 _ _ fact1318 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1345 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2941 : Nonempty (sp57) := condition1328
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1346 : ¬(Finite (sp21)) :=
  propLogic14 _ _ fact1320 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1347 : ¬(Countable (sp21)) :=
  propLogic14 _ _ fact1321 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1348 : FirstCountableTopology (sp21) :=
  propLogic18 _ _ fact1322 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1349 : SecondCountableTopology (sp21) :=
  propLogic18 _ _ fact1324 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1350 : BaireSpace (sp21) :=
  propLogic18 _ _ fact1325 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1351 : T0Space (sp21) :=
  propLogic18 _ _ fact1326 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1352 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp53)) :=
  propLogic18 _ _ fact77 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1353 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2959 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2959
private theorem fact1354 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h2958 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2960 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic38 _ _ _ Shared03.fact249 («conditional_rule.product-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1355 : ¬(T1Space (sp51)) :=
  have _h2963 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2964 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic38 _ _ _ Shared03.fact1092 («conditional_rule.product-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2967 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2968 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic67 _ _ _ Shared00.fact550 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1357 : ¬(T2Space (sp51)) :=
  have _h2971 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2972 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared00.fact554 («conditional_rule.product-t2» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1358 : TopologyByExample.DSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact216 Shared03.fact219 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1359 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic6 _ _ _ Shared00.fact555 Shared03.fact1059 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1360 : TopologyByExample.SoberSpace (sp51) :=
  propLogic6 _ _ _ Shared00.fact553 Shared03.fact1058 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1361 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h2981 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2982 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact73 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1362 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h2985 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2986 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic39 _ _ _ _ _ Shared03.fact125 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1363 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h2989 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2990 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact72 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h2993 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h2994 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact83 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1365 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact97 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1366 : ¬(CompactSpace (sp51)) :=
  have _h2999 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3000 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact91 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1367 : LocallyCompactSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact96 Shared03.fact209 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1368 : ¬(PrespectralSpace (sp51)) :=
  have _h3005 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3006 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact71 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1369 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h3009 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3010 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic65 _ _ _ _ _ Shared03.fact86 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1370 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h3013 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3014 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact122 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1371 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3017 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3018 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared00.fact556 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1372 : ¬(Finite (sp51)) :=
  have _h3021 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3022 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact113 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1373 : ¬(Countable (sp51)) :=
  have _h3025 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3026 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic35 _ _ _ Shared03.fact106 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1374 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ _ Shared03.fact116 Shared03.fact229 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1375 : SecondCountableTopology (sp51) :=
  propLogic6 _ _ _ Shared03.fact128 Shared03.fact228 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1376 : BaireSpace (sp51) :=
  have _h3033 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition48
  have _h3034 : Nonempty TopologyByExample.NatTopScottSpace := condition1353
  propLogic68 _ _ _ _ _ _ _ Shared00.fact545 Shared03.fact209 Shared03.fact1059 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : T0Space (sp51) :=
  propLogic6 _ _ _ Shared03.fact141 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1378 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1512 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1379 : ¬(T1Space (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1514 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1380 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1508 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1381 : ¬(T2Space (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1515 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1382 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1505 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1383 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1516 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1384 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1511 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1385 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic19 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1386 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic19 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1387 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic19 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1388 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic19 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1389 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic19 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1390 : ¬(CompactSpace (sp5)) :=
  propLogic19 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1391 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic19 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1392 : ¬(PrespectralSpace (sp5)) :=
  propLogic19 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1393 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1503 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1394 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic19 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1395 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1517 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1396 : ¬(Finite (sp5)) :=
  propLogic19 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1397 : Countable (sp5) :=
  propLogic66 _ _ _ Shared03.fact1223 Shared03.fact1504 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1398 : FirstCountableTopology (sp5) :=
  propLogic66 _ _ _ Shared03.fact1233 Shared03.fact1507 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1399 : SecondCountableTopology (sp5) :=
  propLogic66 _ _ _ fact1323 Shared03.fact1510 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1400 : BaireSpace (sp5) :=
  propLogic66 _ _ _ Shared03.fact1203 Shared03.fact1502 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1401 : T0Space (sp5) :=
  propLogic66 _ _ _ Shared03.fact1250 Shared03.fact1513 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1402 : TopologyByExample.TDSpace (sp15) :=
  propLogic37 _ _ _ Shared00.fact593 Shared00.fact926 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1403 : ¬(T1Space (sp15)) :=
  propLogic36 _ _ _ Shared00.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1404 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic36 _ _ _ Shared00.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1405 : ¬(T2Space (sp15)) :=
  propLogic36 _ _ _ Shared00.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1406 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic36 _ _ _ Shared00.fact909 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1407 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic36 _ _ _ Shared00.fact932 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1408 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic36 _ _ _ Shared00.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1409 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic34 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1410 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic34 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1411 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic34 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1412 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic34 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1413 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1414 : ¬(CompactSpace (sp15)) :=
  propLogic34 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1415 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1416 : ¬(PrespectralSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1417 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic36 _ _ _ Shared00.fact892 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1418 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic34 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1419 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic36 _ _ _ Shared00.fact940 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1420 : ¬(Finite (sp15)) :=
  propLogic34 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1421 : Countable (sp15) :=
  propLogic37 _ _ _ Shared03.fact1223 Shared00.fact907 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1422 : FirstCountableTopology (sp15) :=
  propLogic37 _ _ _ Shared03.fact1233 Shared00.fact912 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1423 : SecondCountableTopology (sp15) :=
  propLogic37 _ _ _ fact1323 Shared00.fact920 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1424 : BaireSpace (sp15) :=
  propLogic37 _ _ _ Shared03.fact1203 Shared00.fact888 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1425 : T0Space (sp15) :=
  propLogic37 _ _ _ Shared03.fact1250 Shared00.fact927 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1426 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic12 _ _ _ Shared03.fact345 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : ¬(T1Space (sp22)) :=
  propLogic12 _ _ _ Shared02.fact1180 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic12 _ _ _ Shared02.fact1169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : ¬(T2Space (sp22)) :=
  propLogic12 _ _ _ Shared02.fact1182 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1430 : TopologyByExample.DSpace (sp22) :=
  propLogic66 _ _ _ Shared00.fact588 Shared02.fact1161 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1431 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic66 _ _ _ Shared00.fact595 Shared02.fact1184 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1432 : TopologyByExample.SoberSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact1218 Shared02.fact1176 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1433 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic19 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1434 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic19 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1435 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic19 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1436 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic19 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1437 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1438 : ¬(CompactSpace (sp22)) :=
  propLogic19 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1439 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1440 : ¬(PrespectralSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1441 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic12 _ _ _ Shared03.fact281 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1442 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic19 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1443 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic12 _ _ _ Shared02.fact1187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1444 : ¬(Finite (sp22)) :=
  propLogic19 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1445 : Countable (sp22) :=
  propLogic66 _ _ _ Shared03.fact1223 Shared03.fact306 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1446 : FirstCountableTopology (sp22) :=
  propLogic66 _ _ _ Shared03.fact1233 Shared03.fact1506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1447 : SecondCountableTopology (sp22) :=
  propLogic66 _ _ _ fact1323 Shared03.fact1509 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1448 : BaireSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact1203 Shared03.fact1501 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : T0Space (sp22) :=
  propLogic66 _ _ _ Shared03.fact1250 Shared03.fact350 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : TopologyByExample.TDSpace (sp52) :=
  propLogic6 _ _ _ Shared00.fact593 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1451 : ¬(T1Space (sp52)) :=
  have _h3185 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3186 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1452 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h3189 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1453 : ¬(T2Space (sp52)) :=
  have _h3193 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3194 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1454 : TopologyByExample.DSpace (sp52) :=
  propLogic6 _ _ _ Shared00.fact588 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1455 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic6 _ _ _ Shared00.fact595 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1456 : TopologyByExample.SoberSpace (sp52) :=
  propLogic6 _ _ _ Shared03.fact1218 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1457 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h3203 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3204 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared00.fact571 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h3207 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic39 _ _ _ _ _ Shared00.fact592 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1459 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h3211 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared00.fact574 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1460 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h3215 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3216 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared00.fact573 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1461 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  have _h3219 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared03.fact1219 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1462 : ¬(CompactSpace (sp52)) :=
  have _h3223 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared00.fact582 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1463 : ¬(LocallyCompactSpace (sp52)) :=
  have _h3227 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic67 _ _ _ Shared03.fact1212 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1464 : ¬(PrespectralSpace (sp52)) :=
  have _h3231 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared03.fact1213 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1465 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h3235 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3236 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h3239 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3240 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared00.fact591 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1467 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h3243 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3244 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic38 _ _ _ Shared02.fact660 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1468 : ¬(Finite (sp52)) :=
  have _h3247 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic35 _ _ _ Shared00.fact589 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1469 : Countable (sp52) :=
  propLogic6 _ _ _ Shared03.fact1223 Shared03.fact1474 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1470 : FirstCountableTopology (sp52) :=
  propLogic6 _ _ _ Shared03.fact1233 Shared03.fact983 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1471 : SecondCountableTopology (sp52) :=
  propLogic6 _ _ _ fact1323 Shared03.fact1490 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1472 : BaireSpace (sp52) :=
  have _h3257 : Nonempty TopologyByExample.MetricFan := condition1303
  have _h3258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition592
  propLogic68 _ _ _ _ _ _ _ Shared03.fact1203 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1473 : T0Space (sp52) :=
  propLogic6 _ _ _ Shared03.fact1250 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1474 : TopologyByExample.TDSpace (sp63) :=
  propLogic83 _ _ _ Shared00.fact593 Shared03.fact1821 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1475 : T1Space (sp63) :=
  propLogic83 _ _ _ Shared03.fact1228 Shared03.fact1817 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact1835 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1477 : ¬(T2Space (sp63)) :=
  propLogic38 _ _ _ Shared03.fact1840 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1478 : TopologyByExample.DSpace (sp63) :=
  propLogic83 _ _ _ Shared00.fact588 Shared03.fact1833 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1479 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic83 _ _ _ Shared00.fact595 Shared03.fact1842 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1480 : TopologyByExample.SoberSpace (sp63) :=
  propLogic83 _ _ _ Shared03.fact1218 Shared03.fact1838 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic35 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic35 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic35 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic35 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1485 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1486 : ¬(CompactSpace (sp63)) :=
  propLogic35 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1487 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1488 : ¬(PrespectralSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1489 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact1826 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic35 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact1843 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1492 : ¬(Finite (sp63)) :=
  propLogic35 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1493 : Countable (sp63) :=
  propLogic83 _ _ _ Shared03.fact1223 Shared03.fact1832 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1494 : FirstCountableTopology (sp63) :=
  propLogic83 _ _ _ Shared03.fact1233 Shared03.fact1834 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1495 : SecondCountableTopology (sp63) :=
  propLogic83 _ _ _ fact1323 Shared03.fact1831 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1496 : BaireSpace (sp63) :=
  propLogic83 _ _ _ Shared03.fact1203 Shared03.fact1825 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1497 : T0Space (sp63) :=
  propLogic83 _ _ _ Shared03.fact1250 Shared03.fact1839 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1498 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic14 _ _ fact1378 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1499 : Nonempty (sp5) := by
  have h3314 : Nonempty TopologyByExample.MetricFan := condition1303
  let : Nonempty TopologyByExample.MetricFan := h3314
  have h3313 : Nonempty (sp5) := inferInstance
  exact h3313
private theorem fact1500 : ¬(T1Space (sp1)) :=
  have _h3315 : Nonempty (sp5) := condition1499
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3318 : Nonempty (sp5) := condition1499
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1502 : ¬(T2Space (sp1)) :=
  have _h3321 : Nonempty (sp5) := condition1499
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1503 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic14 _ _ fact1382 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1504 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic14 _ _ fact1383 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1505 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic14 _ _ fact1384 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1506 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact1385 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1507 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic14 _ _ fact1386 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1508 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic14 _ _ fact1387 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1509 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic14 _ _ fact1388 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1510 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic14 _ _ fact1389 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1511 : CompactSpace (sp1) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1512 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact1391 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1513 : ¬(PrespectralSpace (sp1)) :=
  propLogic14 _ _ fact1392 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1514 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic14 _ _ fact1393 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1515 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic14 _ _ fact1394 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3350 : Nonempty (sp5) := condition1499
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1517 : ¬(Finite (sp1)) :=
  propLogic14 _ _ fact1396 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1518 : Countable (sp1) :=
  propLogic18 _ _ fact1397 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1519 : FirstCountableTopology (sp1) :=
  propLogic18 _ _ fact1398 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1520 : SecondCountableTopology (sp1) :=
  propLogic18 _ _ fact1399 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1521 : BaireSpace (sp1) :=
  propLogic18 _ _ fact1400 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1522 : T0Space (sp1) :=
  propLogic18 _ _ fact1401 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1523 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (sp52)) :=
  propLogic18 _ _ fact1450 («conditional_rule.open-extension-t-d» (X := (sp52)))
private theorem fact1524 : TopologyByExample.TDSpace (sp4) :=
  propLogic83 _ _ _ Shared03.fact1016 fact1523 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1525 : ¬(T1Space (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1019 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1274 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1527 : ¬(T2Space (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1291 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1528 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1013 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1014 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1531 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1457 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic38 _ _ _ fact1531 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1458 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic38 _ _ _ fact1533 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1535 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1459 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic38 _ _ _ fact1535 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1537 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1460 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact1538 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic38 _ _ _ fact1537 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1539 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1461 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact1540 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic38 _ _ _ fact1539 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1541 : CompactSpace (TopologyByExample.OpenExtension (sp52)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact1542 : CompactSpace (sp4) :=
  propLogic83 _ _ _ Shared02.fact619 fact1541 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1543 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1463 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact1544 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic38 _ _ _ fact1543 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1545 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1464 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact1546 : ¬(PrespectralSpace (sp4)) :=
  propLogic38 _ _ _ fact1545 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1547 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1465 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact1548 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic38 _ _ _ fact1547 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1549 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (sp52))) :=
  propLogic14 _ _ fact1466 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact1550 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic38 _ _ _ fact1549 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1551 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1552 : ¬(Finite (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1273 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1553 : Countable (TopologyByExample.OpenExtension (sp52)) :=
  propLogic18 _ _ fact1469 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact1554 : Countable (sp4) :=
  propLogic83 _ _ _ Shared03.fact1009 fact1553 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1555 : FirstCountableTopology (TopologyByExample.OpenExtension (sp52)) :=
  propLogic18 _ _ fact1470 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact1556 : FirstCountableTopology (sp4) :=
  propLogic83 _ _ _ Shared03.fact1006 fact1555 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1557 : SecondCountableTopology (TopologyByExample.OpenExtension (sp52)) :=
  propLogic18 _ _ fact1471 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact1558 : SecondCountableTopology (sp4) :=
  propLogic83 _ _ _ Shared03.fact1010 fact1557 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1559 : BaireSpace (TopologyByExample.OpenExtension (sp52)) :=
  propLogic18 _ _ fact1472 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact1560 : BaireSpace (sp4) :=
  propLogic83 _ _ _ Shared03.fact999 fact1559 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1561 : T0Space (TopologyByExample.OpenExtension (sp52)) :=
  propLogic18 _ _ fact1473 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact1562 : T0Space (sp4) :=
  propLogic83 _ _ _ Shared03.fact1012 fact1561 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp52))))
private theorem fact1563 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic14 _ _ fact1426 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1564 : Nonempty (sp22) := by
  have h3448 : Nonempty TopologyByExample.MetricFan := condition1303
  let : Nonempty TopologyByExample.MetricFan := h3448
  have h3447 : Nonempty (sp22) := inferInstance
  exact h3447
private theorem fact1565 : ¬(T1Space (sp9)) :=
  have _h3449 : Nonempty (sp22) := condition1564
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact1566 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3452 : Nonempty (sp22) := condition1564
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact1567 : ¬(T2Space (sp9)) :=
  have _h3455 : Nonempty (sp22) := condition1564
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact1568 : TopologyByExample.DSpace (sp9) :=
  propLogic18 _ _ fact1430 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact1569 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic18 _ _ fact1431 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact1570 : TopologyByExample.SoberSpace (sp9) :=
  propLogic18 _ _ fact1432 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact1571 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ fact1433 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact1572 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic14 _ _ fact1434 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact1573 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic14 _ _ fact1435 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact1574 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic14 _ _ fact1436 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact1575 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic14 _ _ fact1437 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact1576 : CompactSpace (sp9) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact1577 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic14 _ _ fact1439 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact1578 : ¬(PrespectralSpace (sp9)) :=
  propLogic14 _ _ fact1440 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact1579 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic14 _ _ fact1441 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact1580 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic14 _ _ fact1442 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact1581 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3484 : Nonempty (sp22) := condition1564
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact1582 : ¬(Finite (sp9)) :=
  propLogic14 _ _ fact1444 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact1583 : Countable (sp9) :=
  propLogic18 _ _ fact1445 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact1584 : FirstCountableTopology (sp9) :=
  propLogic18 _ _ fact1446 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact1585 : SecondCountableTopology (sp9) :=
  propLogic18 _ _ fact1447 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact1586 : BaireSpace (sp9) :=
  propLogic18 _ _ fact1448 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact1587 : T0Space (sp9) :=
  propLogic18 _ _ fact1449 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact1588 : TopologyByExample.TDSpace (sp26) :=
  propLogic18 _ _ fact1474 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1589 : Nonempty (sp63) := by
  have h3502 : Nonempty TopologyByExample.MetricFan := condition1303
  let : Nonempty TopologyByExample.MetricFan := h3502
  have h3501 : Nonempty (sp63) := inferInstance
  exact h3501
private theorem fact1590 : ¬(T1Space (sp26)) :=
  have _h3503 : Nonempty (sp63) := condition1589
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact1591 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3506 : Nonempty (sp63) := condition1589
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact1592 : ¬(T2Space (sp26)) :=
  have _h3509 : Nonempty (sp63) := condition1589
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact1593 : TopologyByExample.DSpace (sp26) :=
  propLogic18 _ _ fact1478 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact1594 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic18 _ _ fact1479 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact1595 : TopologyByExample.SoberSpace (sp26) :=
  propLogic18 _ _ fact1480 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact1596 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic14 _ _ fact1481 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact1597 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic14 _ _ fact1482 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact1598 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic14 _ _ fact1483 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact1599 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic14 _ _ fact1484 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact1600 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic14 _ _ fact1485 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact1601 : CompactSpace (sp26) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact1602 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic14 _ _ fact1487 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact1603 : ¬(PrespectralSpace (sp26)) :=
  propLogic14 _ _ fact1488 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact1604 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic14 _ _ fact1489 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact1605 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic14 _ _ fact1490 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact1606 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3538 : Nonempty (sp63) := condition1589
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1607 : ¬(Finite (sp26)) :=
  propLogic14 _ _ fact1492 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact1608 : Countable (sp26) :=
  propLogic18 _ _ fact1493 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact1609 : FirstCountableTopology (sp26) :=
  propLogic18 _ _ fact1494 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact1610 : SecondCountableTopology (sp26) :=
  propLogic18 _ _ fact1495 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact1611 : BaireSpace (sp26) :=
  propLogic18 _ _ fact1496 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact1612 : T0Space (sp26) :=
  propLogic18 _ _ fact1497 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact1613 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1497 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1614 : ¬(T1Space (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1499 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1615 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1494 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1616 : ¬(T2Space (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1500 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1617 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1492 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1618 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1501 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1619 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1496 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1620 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1621 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic19 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1622 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic19 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1623 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic19 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1624 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1625 : ¬(CompactSpace (sp19)) :=
  propLogic19 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1626 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1627 : ¬(PrespectralSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1628 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact580 Shared02.fact1490 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1629 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic19 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1630 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1502 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1631 : ¬(Finite (sp19)) :=
  propLogic19 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1632 : Countable (sp19) :=
  propLogic66 _ _ _ Shared03.fact1223 Shared02.fact1491 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1633 : FirstCountableTopology (sp19) :=
  propLogic66 _ _ _ Shared03.fact1233 Shared02.fact1493 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1634 : SecondCountableTopology (sp19) :=
  propLogic66 _ _ _ fact1323 Shared02.fact1495 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1635 : BaireSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact1203 Shared02.fact1488 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1636 : T0Space (sp19) :=
  propLogic66 _ _ _ Shared03.fact1250 Shared02.fact1498 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1637 : TopologyByExample.TDSpace (sp59) :=
  propLogic83 _ _ _ Shared00.fact593 Shared03.fact1016 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1638 : ¬(T1Space (sp59)) :=
  propLogic38 _ _ _ Shared03.fact1019 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1639 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact1274 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1640 : ¬(T2Space (sp59)) :=
  propLogic38 _ _ _ Shared03.fact1291 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1641 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1642 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact1013 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1643 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact1014 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1644 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic35 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1645 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic35 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1646 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic35 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1647 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic35 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1648 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic35 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1649 : ¬(CompactSpace (sp59)) :=
  propLogic35 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1650 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic35 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1651 : ¬(PrespectralSpace (sp59)) :=
  propLogic35 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1652 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic83 _ _ _ Shared00.fact580 Shared02.fact618 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1653 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic35 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1654 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1655 : ¬(Finite (sp59)) :=
  propLogic35 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1656 : Countable (sp59) :=
  propLogic83 _ _ _ Shared03.fact1223 Shared03.fact1009 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1657 : FirstCountableTopology (sp59) :=
  propLogic83 _ _ _ Shared03.fact1233 Shared03.fact1006 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1658 : SecondCountableTopology (sp59) :=
  propLogic83 _ _ _ fact1323 Shared03.fact1010 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1659 : BaireSpace (sp59) :=
  propLogic83 _ _ _ Shared03.fact1203 Shared03.fact999 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1660 : T0Space (sp59) :=
  propLogic83 _ _ _ Shared03.fact1250 Shared03.fact1012 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1661 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1662 : ¬(T1Space (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1663 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1664 : ¬(T2Space (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1665 : TopologyByExample.DSpace (sp62) :=
  propLogic83 _ _ _ Shared00.fact588 Shared03.fact219 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1666 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic83 _ _ _ Shared00.fact595 Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1667 : TopologyByExample.SoberSpace (sp62) :=
  propLogic83 _ _ _ Shared03.fact1218 Shared03.fact1058 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1668 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic35 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1669 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic35 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1670 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic35 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1671 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic35 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1672 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1673 : ¬(CompactSpace (sp62)) :=
  propLogic35 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : ¬(PrespectralSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1676 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic83 _ _ _ Shared00.fact580 Shared03.fact1423 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1677 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic35 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1678 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1679 : ¬(Finite (sp62)) :=
  propLogic35 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1680 : Countable (sp62) :=
  propLogic83 _ _ _ Shared03.fact1223 Shared03.fact227 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1681 : FirstCountableTopology (sp62) :=
  propLogic83 _ _ _ Shared03.fact1233 Shared03.fact229 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1682 : SecondCountableTopology (sp62) :=
  propLogic83 _ _ _ fact1323 Shared03.fact228 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1683 : BaireSpace (sp62) :=
  propLogic83 _ _ _ Shared03.fact1203 Shared02.fact1487 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1684 : T0Space (sp62) :=
  propLogic83 _ _ _ Shared03.fact1250 Shared03.fact254 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1685 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic14 _ _ fact1613 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1686 : Nonempty (sp19) := by
  have h3700 : Nonempty TopologyByExample.MetricFan := condition1303
  let : Nonempty TopologyByExample.MetricFan := h3700
  have h3699 : Nonempty (sp19) := inferInstance
  exact h3699
private theorem fact1687 : ¬(T1Space (sp7)) :=
  have _h3701 : Nonempty (sp19) := condition1686
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact1688 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3704 : Nonempty (sp19) := condition1686
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact1689 : ¬(T2Space (sp7)) :=
  have _h3707 : Nonempty (sp19) := condition1686
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact1690 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic14 _ _ fact1617 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact1691 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic14 _ _ fact1618 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact1692 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic14 _ _ fact1619 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact1693 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic14 _ _ fact1620 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact1694 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic14 _ _ fact1621 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact1695 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic14 _ _ fact1622 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact1696 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic14 _ _ fact1623 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact1697 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic14 _ _ fact1624 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact1698 : CompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact1699 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic14 _ _ fact1626 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact1700 : ¬(PrespectralSpace (sp7)) :=
  propLogic14 _ _ fact1627 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact1701 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic18 _ _ fact1628 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact1702 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic14 _ _ fact1629 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact1703 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3736 : Nonempty (sp19) := condition1686
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1704 : ¬(Finite (sp7)) :=
  propLogic14 _ _ fact1631 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact1705 : Countable (sp7) :=
  propLogic18 _ _ fact1632 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact1706 : FirstCountableTopology (sp7) :=
  propLogic18 _ _ fact1633 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact1707 : SecondCountableTopology (sp7) :=
  propLogic18 _ _ fact1634 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact1708 : BaireSpace (sp7) :=
  propLogic18 _ _ fact1635 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact1709 : T0Space (sp7) :=
  propLogic18 _ _ fact1636 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact1710 : TopologyByExample.TDSpace (sp23) :=
  propLogic18 _ _ fact1637 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1711 : Nonempty (sp59) := by
  have h3754 : Nonempty TopologyByExample.MetricFan := condition1303
  let : Nonempty TopologyByExample.MetricFan := h3754
  have h3753 : Nonempty (sp59) := inferInstance
  exact h3753
private theorem fact1712 : ¬(T1Space (sp23)) :=
  have _h3755 : Nonempty (sp59) := condition1711
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1713 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3758 : Nonempty (sp59) := condition1711
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1714 : ¬(T2Space (sp23)) :=
  have _h3761 : Nonempty (sp59) := condition1711
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1715 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic14 _ _ fact1641 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1716 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic14 _ _ fact1642 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1717 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic14 _ _ fact1643 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1718 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic14 _ _ fact1644 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1719 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic14 _ _ fact1645 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1720 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic14 _ _ fact1646 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1721 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic14 _ _ fact1647 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1722 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic14 _ _ fact1648 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1723 : CompactSpace (sp23) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1724 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic14 _ _ fact1650 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1725 : ¬(PrespectralSpace (sp23)) :=
  propLogic14 _ _ fact1651 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1726 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic18 _ _ fact1652 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1727 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic14 _ _ fact1653 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1728 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3790 : Nonempty (sp59) := condition1711
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1729 : ¬(Finite (sp23)) :=
  propLogic14 _ _ fact1655 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1730 : Countable (sp23) :=
  propLogic18 _ _ fact1656 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1731 : FirstCountableTopology (sp23) :=
  propLogic18 _ _ fact1657 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1732 : SecondCountableTopology (sp23) :=
  propLogic18 _ _ fact1658 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1733 : BaireSpace (sp23) :=
  propLogic18 _ _ fact1659 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1734 : T0Space (sp23) :=
  propLogic18 _ _ fact1660 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1735 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic14 _ _ fact1661 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1736 : Nonempty (sp62) := by
  have h3808 : Nonempty TopologyByExample.MetricFan := condition1303
  let : Nonempty TopologyByExample.MetricFan := h3808
  have h3807 : Nonempty (sp62) := inferInstance
  exact h3807
private theorem fact1737 : ¬(T1Space (sp25)) :=
  have _h3809 : Nonempty (sp62) := condition1736
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact1738 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h3812 : Nonempty (sp62) := condition1736
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact1739 : ¬(T2Space (sp25)) :=
  have _h3815 : Nonempty (sp62) := condition1736
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact1740 : TopologyByExample.DSpace (sp25) :=
  propLogic18 _ _ fact1665 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact1741 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic18 _ _ fact1666 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact1742 : TopologyByExample.SoberSpace (sp25) :=
  propLogic18 _ _ fact1667 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact1743 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic14 _ _ fact1668 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact1744 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic14 _ _ fact1669 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact1745 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic14 _ _ fact1670 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact1746 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic14 _ _ fact1671 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact1747 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic14 _ _ fact1672 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact1748 : CompactSpace (sp25) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact1749 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic14 _ _ fact1674 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact1750 : ¬(PrespectralSpace (sp25)) :=
  propLogic14 _ _ fact1675 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact1751 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic18 _ _ fact1676 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact1752 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic14 _ _ fact1677 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact1753 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h3844 : Nonempty (sp62) := condition1736
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1754 : ¬(Finite (sp25)) :=
  propLogic14 _ _ fact1679 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact1755 : Countable (sp25) :=
  propLogic18 _ _ fact1680 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact1756 : FirstCountableTopology (sp25) :=
  propLogic18 _ _ fact1681 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact1757 : SecondCountableTopology (sp25) :=
  propLogic18 _ _ fact1682 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact1758 : BaireSpace (sp25) :=
  propLogic18 _ _ fact1683 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact1759 : T0Space (sp25) :=
  propLogic18 _ _ fact1684 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact1760 : TopologyByExample.TDSpace (sp70) :=
  propLogic18 _ _ Shared00.fact593 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1761 : ¬(T1Space (sp70)) :=
  have _h3861 : Nonempty TopologyByExample.MetricFan := condition1303
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1762 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3864 : Nonempty TopologyByExample.MetricFan := condition1303
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1763 : ¬(T2Space (sp70)) :=
  have _h3867 : Nonempty TopologyByExample.MetricFan := condition1303
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1764 : TopologyByExample.DSpace (sp70) :=
  propLogic18 _ _ Shared00.fact588 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1765 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic18 _ _ Shared00.fact595 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1766 : TopologyByExample.SoberSpace (sp70) :=
  propLogic18 _ _ Shared03.fact1218 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1767 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic14 _ _ Shared00.fact571 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1768 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic14 _ _ Shared00.fact592 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1769 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic14 _ _ Shared00.fact574 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1770 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic14 _ _ Shared00.fact573 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1771 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic14 _ _ Shared03.fact1219 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1772 : CompactSpace (sp70) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1773 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic14 _ _ Shared03.fact1212 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1774 : ¬(PrespectralSpace (sp70)) :=
  propLogic14 _ _ Shared03.fact1213 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1775 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic18 _ _ Shared00.fact580 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1776 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic14 _ _ Shared00.fact591 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1777 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3896 : Nonempty TopologyByExample.MetricFan := condition1303
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1778 : ¬(Finite (sp70)) :=
  propLogic14 _ _ Shared00.fact589 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1779 : Countable (sp70) :=
  propLogic18 _ _ Shared03.fact1223 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1780 : FirstCountableTopology (sp70) :=
  propLogic18 _ _ Shared03.fact1233 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1781 : SecondCountableTopology (sp70) :=
  propLogic18 _ _ fact1323 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1782 : BaireSpace (sp70) :=
  propLogic18 _ _ Shared03.fact1203 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1783 : T0Space (sp70) :=
  propLogic18 _ _ Shared03.fact1250 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1784 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic8 _ _ _ Shared03.fact1202 Shared03.fact1216 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1785 : TopologyByExample.TDSpace (sp0) :=
  propLogic66 _ _ _ fact666 Shared00.fact372 («conditional_rule.sum-t-d» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1786 : ¬(T1Space (sp0)) :=
  propLogic19 _ _ _ fact669 («conditional_rule.sum-t1» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1787 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic19 _ _ _ fact670 («conditional_rule.sum-kc-space» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1788 : ¬(T2Space (sp0)) :=
  propLogic19 _ _ _ fact671 («conditional_rule.sum-t2» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1789 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic19 _ _ _ fact672 («conditional_rule.sum-d-space» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1790 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic19 _ _ _ fact673 («conditional_rule.sum-well-filtered» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1791 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic19 _ _ _ fact674 («conditional_rule.sum-sober» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1792 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic19 _ _ _ fact675 («conditional_rule.sum-alexandrov» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1793 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic19 _ _ _ fact676 («conditional_rule.sum-scott» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1794 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic19 _ _ _ fact677 («conditional_rule.sum-b-space» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1795 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic19 _ _ _ fact678 («conditional_rule.sum-c-space» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1796 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic66 _ _ _ fact679 Shared02.fact481 («conditional_rule.sum-core-compact» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1797 : ¬(CompactSpace (sp0)) :=
  propLogic19 _ _ _ fact680 («conditional_rule.sum-compact» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1798 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic12 _ _ _ Shared02.fact473 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1799 : ¬(PrespectralSpace (sp0)) :=
  propLogic19 _ _ _ fact682 («conditional_rule.sum-compact-open-basis» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1800 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic19 _ _ _ fact683 («conditional_rule.sum-coherent» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1801 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic19 _ _ _ fact684 («conditional_rule.sum-noetherian» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1802 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic19 _ _ _ fact685 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1803 : ¬(Finite (sp0)) :=
  propLogic19 _ _ _ fact686 («conditional_rule.sum-finite» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1804 : ¬(Countable (sp0)) :=
  propLogic19 _ _ _ fact687 («conditional_rule.sum-countable» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1805 : ¬(FirstCountableTopology (sp0)) :=
  propLogic19 _ _ _ fact688 («conditional_rule.sum-first-countable» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1806 : ¬(SecondCountableTopology (sp0)) :=
  propLogic19 _ _ _ fact689 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1807 : BaireSpace (sp0) :=
  propLogic66 _ _ _ fact690 Shared02.fact471 («conditional_rule.sum-baire» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1808 : T0Space (sp0) :=
  propLogic66 _ _ _ fact691 Shared02.fact501 («conditional_rule.sum-t0» (X := (sp3)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1809 : TopologyByExample.TDSpace (sp40) :=
  propLogic83 _ _ _ Shared03.fact1246 Shared03.fact1411 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1810 : T1Space (sp40) :=
  propLogic83 _ _ _ Shared03.fact1226 Shared03.fact1410 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1811 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1236 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1812 : ¬(T2Space (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1254 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1813 : TopologyByExample.DSpace (sp40) :=
  propLogic83 _ _ _ Shared03.fact1227 fact301 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1814 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1243 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1815 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1244 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1816 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic35 _ _ _ Shared01.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1817 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic35 _ _ _ Shared01.fact35 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1818 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic35 _ _ _ Shared01.fact17 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1819 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic35 _ _ _ Shared01.fact16 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1820 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic83 _ _ _ Shared01.fact26 Shared03.fact1396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1821 : ¬(CompactSpace (sp40)) :=
  propLogic38 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1822 : LocallyCompactSpace (sp40) :=
  propLogic83 _ _ _ Shared01.fact32 Shared03.fact1395 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1823 : ¬(PrespectralSpace (sp40)) :=
  propLogic38 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1824 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1207 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1825 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic35 _ _ _ Shared01.fact33 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1826 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic35 _ _ _ Shared03.fact1258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1827 : ¬(Finite (sp40)) :=
  propLogic35 _ _ _ Shared01.fact29 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1828 : ¬(Countable (sp40)) :=
  propLogic38 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1829 : FirstCountableTopology (sp40) :=
  propLogic83 _ _ _ Shared03.fact1232 Shared03.fact1405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1830 : ¬(SecondCountableTopology (sp40)) :=
  propLogic38 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1831 : BaireSpace (sp40) :=
  propLogic83 _ _ _ Shared03.fact1200 fact1073 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1832 : T0Space (sp40) :=
  propLogic83 _ _ _ Shared03.fact1249 Shared03.fact1414 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1833 : TopologyByExample.TDSpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact1246 Shared00.fact593 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1834 : TopologyByExample.TDSpace (sp17) :=
  propLogic83 _ _ _ fact1833 Shared03.fact1411 («conditional_rule.sum-t-d» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1835 : T1Space (sp39) :=
  propLogic83 _ _ _ Shared03.fact1226 Shared03.fact1228 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1836 : T1Space (sp17) :=
  propLogic83 _ _ _ fact1835 Shared03.fact1410 («conditional_rule.sum-t1» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1837 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1236 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1838 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic35 _ _ _ fact1837 («conditional_rule.sum-kc-space» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1839 : ¬(T2Space (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1254 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1840 : ¬(T2Space (sp17)) :=
  propLogic35 _ _ _ fact1839 («conditional_rule.sum-t2» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1841 : TopologyByExample.DSpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact1227 Shared00.fact588 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1842 : TopologyByExample.DSpace (sp17) :=
  propLogic83 _ _ _ fact1841 fact301 («conditional_rule.sum-d-space» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1843 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1243 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1844 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic35 _ _ _ fact1843 («conditional_rule.sum-well-filtered» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1845 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1244 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1846 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic35 _ _ _ fact1845 («conditional_rule.sum-sober» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1847 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic38 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1848 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic38 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1849 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic38 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1850 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic38 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1851 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic38 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1852 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic35 _ _ _ fact1851 («conditional_rule.sum-core-compact» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1853 : ¬(CompactSpace (sp17)) :=
  propLogic38 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1854 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic38 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1855 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic35 _ _ _ fact1854 («conditional_rule.sum-locally-compact» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1856 : ¬(PrespectralSpace (sp17)) :=
  propLogic38 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1857 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1207 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1858 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic35 _ _ _ fact1857 («conditional_rule.sum-coherent» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1859 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic38 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1860 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic38 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1861 : ¬(Finite (sp17)) :=
  propLogic38 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1862 : ¬(Countable (sp17)) :=
  propLogic38 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1863 : FirstCountableTopology (sp39) :=
  propLogic83 _ _ _ Shared03.fact1232 Shared03.fact1233 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1864 : FirstCountableTopology (sp17) :=
  propLogic83 _ _ _ fact1863 Shared03.fact1405 («conditional_rule.sum-first-countable» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1865 : ¬(SecondCountableTopology (sp17)) :=
  propLogic38 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1866 : BaireSpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact1200 Shared03.fact1203 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1867 : BaireSpace (sp17) :=
  propLogic83 _ _ _ fact1866 fact1073 («conditional_rule.sum-baire» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1868 : T0Space (sp39) :=
  propLogic83 _ _ _ Shared03.fact1249 Shared03.fact1250 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1869 : T0Space (sp17) :=
  propLogic83 _ _ _ fact1868 Shared03.fact1414 («conditional_rule.sum-t0» (X := (sp39)) (Y := (TopologyByExample.LongRay)))
private theorem fact1870 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic35 _ _ _ Shared01.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1871 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic35 _ _ _ Shared01.fact35 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1872 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic35 _ _ _ Shared01.fact17 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1873 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic35 _ _ _ Shared01.fact16 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1874 : ¬(CompactSpace (sp39)) :=
  propLogic38 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1875 : ¬(PrespectralSpace (sp39)) :=
  propLogic38 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1876 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic35 _ _ _ Shared01.fact33 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1877 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1878 : ¬(Finite (sp39)) :=
  propLogic35 _ _ _ Shared01.fact29 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1879 : Countable (sp39) :=
  propLogic83 _ _ _ Shared03.fact1222 Shared03.fact1223 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1880 : SecondCountableTopology (sp39) :=
  propLogic83 _ _ _ Shared03.fact1240 fact1323 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1881 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic35 _ _ _ Shared01.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1882 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic35 _ _ _ Shared01.fact35 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1883 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic35 _ _ _ Shared01.fact17 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1884 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic35 _ _ _ Shared01.fact16 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1885 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic35 _ _ _ Shared01.fact33 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1886 : ¬(Finite (sp13)) :=
  propLogic35 _ _ _ Shared01.fact29 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
-- 10001000000000000000000: sum(misra-e0, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (17 : Nat).testBit i.val) :=
  Core.mk_realises 17 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact23, realises3⟩
-- 11001000000000000000000: sum(misra-e0, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (19 : Nat).testBit i.val) :=
  Core.mk_realises 19 (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (19 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact47, realises4⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1482, Shared02.fact1486, fact51, fact53, Shared02.fact1478, fact54, fact55, fact58, fact60, fact71, fact73, Shared02.fact1477, fact74, fact78, fact79, fact80, fact85, fact86, fact89, fact94, fact99, fact102, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared02.fact1482) (dec_false Shared02.fact1486) (dec_false fact51) (dec_false fact53) (dec_false Shared02.fact1478) (dec_false fact54) (dec_false fact55) (dec_false fact58) (dec_false fact60) (dec_false fact71) (dec_false fact73) (dec_true Shared02.fact1477) (dec_false fact74) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact85) (dec_false fact86) (dec_false fact89) (dec_false fact94) (dec_false fact99) (dec_false fact102) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1485, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared00.fact328, Shared00.fact1698, fact105, fact106, Shared00.fact303, Shared00.fact337, Shared00.fact325, Shared00.fact257, Shared00.fact319, Shared00.fact260, Shared00.fact264, Shared00.fact287, Shared00.fact274, fact107, Shared00.fact278, Shared00.fact268, Shared00.fact316, fact108, Shared00.fact306, Shared00.fact294, Shared00.fact309, Shared00.fact322, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared00.fact328) (dec_false Shared00.fact1698) (dec_false fact105) (dec_false fact106) (dec_true Shared00.fact303) (dec_false Shared00.fact337) (dec_false Shared00.fact325) (dec_false Shared00.fact257) (dec_false Shared00.fact319) (dec_false Shared00.fact260) (dec_false Shared00.fact264) (dec_true Shared00.fact287) (dec_false Shared00.fact274) (dec_true fact107) (dec_false Shared00.fact278) (dec_false Shared00.fact268) (dec_false Shared00.fact316) (dec_false fact108) (dec_false Shared00.fact306) (dec_false Shared00.fact294) (dec_false Shared00.fact309) (dec_false Shared00.fact322) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared00.fact332, realises29⟩
-- 00000000000000010000000: sum(misra-e0, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (32768 : Nat).testBit i.val) :=
  Core.mk_realises 32768 (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact133, realises59⟩
-- 10000000000000010000000: sum(misra-e0, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (32769 : Nat).testBit i.val) :=
  Core.mk_realises 32769 (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact157, realises60⟩
-- 10001000000000010000000: sum(misra-e0, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (32785 : Nat).testBit i.val) :=
  Core.mk_realises 32785 (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32785 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact181, realises62⟩
-- 11001000000000010000000: sum(misra-e0, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) := ⟨fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (32787 : Nat).testBit i.val) :=
  Core.mk_realises 32787 (dec_true fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32787 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)), inferInstance, fact205, realises63⟩
-- 00000000000010010000000: open-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact206, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (36864 : Nat).testBit i.val) :=
  Core.mk_realises 36864 (dec_false fact206) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact231, realises76⟩
-- 10001000000010010000000: open-extension(sum(misra-e0, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) := ⟨fact232, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (36881 : Nat).testBit i.val) :=
  Core.mk_realises 36881 (dec_true fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36881 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))), inferInstance, fact256, realises79⟩
-- 00000000000101000000100: sum(long-ray, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  Core.mk_realises 1058816 (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact280, realises227⟩
-- 10000000000101000000100: sum(long-ray, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared03.fact1413, Shared03.fact1418, fact281, fact282, Shared03.fact1404, fact283, fact284, fact285, fact286, fact287, fact288, Shared03.fact1398, fact289, fact290, fact291, fact292, fact293, fact294, fact295, Shared03.fact1402, Shared03.fact1407, Shared03.fact1409, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true Shared03.fact1413) (dec_false Shared03.fact1418) (dec_false fact281) (dec_false fact282) (dec_false Shared03.fact1404) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true Shared03.fact1398) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false Shared03.fact1402) (dec_true Shared03.fact1407) (dec_false Shared03.fact1409) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1416, realises228⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact297, fact298, fact299, fact300, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact321, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact345, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact346, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact346) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact371, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact395, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact419, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact443, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact467, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact468, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact468) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_true fact481) (dec_true fact482) (dec_false fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact492, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact493, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact493) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_true fact506) (dec_true fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact517, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact139, Shared02.fact1100, fact50, fact52, Shared03.fact110, Shared03.fact146, Shared03.fact136, Shared03.fact76, Shared03.fact126, Shared03.fact78, Shared03.fact84, Shared03.fact101, Shared03.fact92, fact77, Shared03.fact94, Shared03.fact87, Shared03.fact123, fact518, Shared03.fact114, Shared03.fact107, Shared03.fact118, Shared03.fact131, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared03.fact139) (dec_false Shared02.fact1100) (dec_false fact50) (dec_false fact52) (dec_false Shared03.fact110) (dec_false Shared03.fact146) (dec_false Shared03.fact136) (dec_false Shared03.fact76) (dec_false Shared03.fact126) (dec_false Shared03.fact78) (dec_false Shared03.fact84) (dec_true Shared03.fact101) (dec_false Shared03.fact92) (dec_true fact77) (dec_false Shared03.fact94) (dec_false Shared03.fact87) (dec_false Shared03.fact123) (dec_false fact518) (dec_false Shared03.fact114) (dec_false Shared03.fact107) (dec_true Shared03.fact118) (dec_true Shared03.fact131) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact142, realises340⟩
-- 10000000000000000000001: sum(misra-e0, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness500 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises500 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  Core.mk_realises 4194305 (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_true fact541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow500 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact542, realises500⟩
-- 10001000000000000000001: sum(misra-e0, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness502 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises502 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  Core.mk_realises 4194321 (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_true fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow502 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact566, realises502⟩
-- 11001000000000000000001: sum(misra-e0, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness503 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises503 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  Core.mk_realises 4194323 (dec_true fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_true fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow503 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact590, realises503⟩
-- 10001110000000000000001: product(misra-e0, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness508 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact591, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises508 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  Core.mk_realises 4194417 (dec_true fact591) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_true fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow508 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact615, realises508⟩
-- 11001110000000000000001: product(misra-e0, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness509 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact616, fact617, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises509 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  Core.mk_realises 4194419 (dec_true fact616) (dec_true fact617) (dec_false fact619) (dec_false fact620) (dec_true fact621) (dec_true fact622) (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow509 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact640, realises509⟩
-- 10001110000010000000001: open-extension(product(misra-e0, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness521 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact641, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises521 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  Core.mk_realises 4198513 (dec_true fact641) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_true fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow521 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact665, realises521⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact666, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact666) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact691, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared00.fact329, Shared00.fact334, Shared00.fact313, Shared00.fact335, Shared00.fact304, Shared00.fact338, Shared00.fact326, Shared00.fact258, Shared00.fact320, Shared00.fact261, Shared00.fact265, Shared00.fact288, Shared00.fact275, fact692, Shared00.fact279, Shared00.fact269, Shared00.fact317, Shared00.fact339, Shared00.fact307, Shared00.fact295, Shared00.fact310, Shared00.fact323, Shared00.fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared00.fact329) (dec_false Shared00.fact334) (dec_false Shared00.fact313) (dec_false Shared00.fact335) (dec_true Shared00.fact304) (dec_false Shared00.fact338) (dec_false Shared00.fact326) (dec_false Shared00.fact258) (dec_false Shared00.fact320) (dec_false Shared00.fact261) (dec_false Shared00.fact265) (dec_true Shared00.fact288) (dec_false Shared00.fact275) (dec_true fact692) (dec_false Shared00.fact279) (dec_false Shared00.fact269) (dec_false Shared00.fact317) (dec_false Shared00.fact339) (dec_false Shared00.fact307) (dec_false Shared00.fact295) (dec_false Shared00.fact310) (dec_false Shared00.fact323) (dec_true Shared00.fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared00.fact333, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_true fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact717, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact718, fact719, fact720, fact721, fact723, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact723) (dec_true fact725) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_true fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact746, realises545⟩
-- 00000000000000010000001: closed-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness578 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises578 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  Core.mk_realises 4227072 (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow578 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact770, realises578⟩
-- 10000000000000010000001: sum(misra-e0, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness579 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises579 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  Core.mk_realises 4227073 (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow579 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact794, realises579⟩
-- 10001000000000010000001: sum(misra-e0, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness581 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises581 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  Core.mk_realises 4227089 (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow581 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact818, realises581⟩
-- 11001000000000010000001: sum(misra-e0, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness582 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) := ⟨fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises582 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  Core.mk_realises 4227091 (dec_true fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow582 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)), inferInstance, fact842, realises582⟩
-- 10001110000000010000001: closed-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness588 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) := ⟨fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises588 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  Core.mk_realises 4227185 (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_true fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow588 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)), inferInstance, fact866, realises588⟩
-- 11111110000000010000001: misra-e0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness591 : (TopologyByExample.TDSpace TopologyByExample.MisraE0) ∧ (T1Space TopologyByExample.MisraE0) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraE0) ∧ (T2Space TopologyByExample.MisraE0) ∧ (TopologyByExample.DSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraE0) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0)) ∧ (¬(CompactSpace TopologyByExample.MisraE0)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraE0)) ∧ (¬(PrespectralSpace TopologyByExample.MisraE0)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraE0) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraE0)) ∧ (¬(Finite TopologyByExample.MisraE0)) ∧ (¬(Countable TopologyByExample.MisraE0)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraE0)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraE0)) ∧ (BaireSpace TopologyByExample.MisraE0) := ⟨Shared02.fact591, Shared02.fact577, Shared02.fact582, Shared02.fact576, Shared02.fact604, Shared02.fact612, Shared02.fact596, Shared02.fact581, Shared02.fact610, Shared02.fact589, Shared02.fact592, Shared02.fact600, Shared02.fact595, Shared02.fact599, Shared02.fact588, Shared02.fact593, Shared02.fact609, Shared02.fact587, Shared02.fact606, Shared02.fact603, Shared02.fact608, Shared02.fact611, Shared02.fact590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises591 : Core.studyRow (TopologyByExample.MisraE0) = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  Core.mk_realises 4227199 (dec_true Shared02.fact591) (dec_true Shared02.fact577) (dec_true Shared02.fact582) (dec_true Shared02.fact576) (dec_true Shared02.fact604) (dec_true Shared02.fact612) (dec_true Shared02.fact596) (dec_false Shared02.fact581) (dec_false Shared02.fact610) (dec_false Shared02.fact589) (dec_false Shared02.fact592) (dec_false Shared02.fact600) (dec_false Shared02.fact595) (dec_false Shared02.fact599) (dec_false Shared02.fact588) (dec_true Shared02.fact593) (dec_false Shared02.fact609) (dec_false Shared02.fact587) (dec_false Shared02.fact606) (dec_false Shared02.fact603) (dec_false Shared02.fact608) (dec_false Shared02.fact611) (dec_true Shared02.fact590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow591 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraE0), inferInstance, Shared02.fact584, realises591⟩
-- 00000000000010010000001: closed-extension(open-extension(sum(misra-e0, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness595 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact867, fact869, fact871, fact875, fact868, fact870, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact893, fact894, fact895, fact891, fact896, fact897⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises595 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  Core.mk_realises 4231168 (dec_false fact867) (dec_false fact869) (dec_false fact871) (dec_false fact875) (dec_false fact868) (dec_false fact870) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_false fact886) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact891) (dec_false fact896) (dec_true fact897)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow595 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact898, realises595⟩
-- 10001000000010010000001: open-extension(sum(misra-e0, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness598 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) := ⟨fact899, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises598 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  Core.mk_realises 4231185 (dec_true fact899) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow598 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))), inferInstance, fact923, realises598⟩
-- 10001110000010010000001: open-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness603 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) := ⟨fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises603 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  Core.mk_realises 4231281 (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_true fact929) (dec_true fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow603 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraE0)), inferInstance, fact947, realises603⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_true fact953) (dec_true fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_true fact960) (dec_true fact961) (dec_false fact962) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact972, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared02.fact1481, Shared02.fact1480, fact62, fact973, fact722, fact724, fact75, fact57, fact59, fact70, fact72, Shared02.fact1476, fact732, fact76, fact69, fact963, fact84, fact68, fact88, fact93, fact98, fact101, fact744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared02.fact1481) (dec_true Shared02.fact1480) (dec_true fact62) (dec_true fact973) (dec_true fact722) (dec_true fact724) (dec_true fact75) (dec_false fact57) (dec_false fact59) (dec_false fact70) (dec_false fact72) (dec_true Shared02.fact1476) (dec_true fact732) (dec_true fact76) (dec_false fact69) (dec_true fact963) (dec_false fact84) (dec_false fact68) (dec_false fact88) (dec_false fact93) (dec_false fact98) (dec_false fact101) (dec_true fact744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared02.fact1484, realises629⟩
-- 11001110000000010001001: sum(metric-fan, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness711 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises711 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  Core.mk_realises 4751475 (dec_true fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_true fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow711 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact997, realises711⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_false fact1010) (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_true fact1020)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1021, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1022, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact1022) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_true fact1045)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1046, realises759⟩
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1047, fact1048, fact1049, fact1050, fact1051, fact1053, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_true fact1053) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_true fact1074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1075, realises760⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_true fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_true fact1098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1099, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1100, fact1102, fact1104, fact1108, fact1101, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1103, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1100) (dec_false fact1102) (dec_false fact1104) (dec_false fact1108) (dec_false fact1101) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_true fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1103) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1126, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_true fact1149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1150, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1151, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1151) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_true fact1174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1175, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_true fact1198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1199, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_true fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_true fact1222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1223, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_true fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_true fact1246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1247, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact1411, Shared03.fact1410, Shared01.fact608, Shared03.fact1392, fact301, fact1052, fact1054, Shared01.fact607, Shared01.fact629, Shared01.fact614, Shared01.fact616, Shared03.fact1396, Shared01.fact618, Shared03.fact1395, Shared01.fact613, Shared01.fact617, Shared01.fact628, Shared01.fact612, Shared01.fact626, Shared03.fact1401, Shared03.fact1405, Shared03.fact1408, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact1411) (dec_true Shared03.fact1410) (dec_true Shared01.fact608) (dec_true Shared03.fact1392) (dec_true fact301) (dec_true fact1052) (dec_true fact1054) (dec_false Shared01.fact607) (dec_false Shared01.fact629) (dec_false Shared01.fact614) (dec_false Shared01.fact616) (dec_true Shared03.fact1396) (dec_false Shared01.fact618) (dec_true Shared03.fact1395) (dec_false Shared01.fact613) (dec_true Shared01.fact617) (dec_false Shared01.fact628) (dec_false Shared01.fact612) (dec_false Shared01.fact626) (dec_false Shared03.fact1401) (dec_true Shared03.fact1405) (dec_false Shared03.fact1408) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact1414, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_true fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_true fact1260) (dec_true fact1261) (dec_false fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_true fact1270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1271, realises842⟩
-- 11111110000000010100101: michael-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness884 : (TopologyByExample.TDSpace TopologyByExample.MichaelLine) ∧ (T1Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.KCSpace TopologyByExample.MichaelLine) ∧ (T2Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.DSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.MichaelLine) ∧ (¬(AlexandrovDiscrete TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(CompactSpace TopologyByExample.MichaelLine)) ∧ (¬(LocallyCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(PrespectralSpace TopologyByExample.MichaelLine)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MichaelLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine)) ∧ (ZeroDimensionalSpace TopologyByExample.MichaelLine) ∧ (¬(Finite TopologyByExample.MichaelLine)) ∧ (¬(Countable TopologyByExample.MichaelLine)) ∧ (FirstCountableTopology TopologyByExample.MichaelLine) ∧ (¬(SecondCountableTopology TopologyByExample.MichaelLine)) ∧ (BaireSpace TopologyByExample.MichaelLine) := ⟨fact1275, fact1274, fact1276, fact1273, fact1277, fact1278, fact1279, fact1282, fact1283, fact1285, fact1284, fact1286, fact1287, fact1281, fact1288, fact1289, fact1290, fact1291, fact1293, fact1296, fact1297, fact1298, fact1299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises884 : Core.studyRow (TopologyByExample.MichaelLine) = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  Core.mk_realises 5406847 (dec_true fact1275) (dec_true fact1274) (dec_true fact1276) (dec_true fact1273) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_false fact1282) (dec_false fact1283) (dec_false fact1285) (dec_false fact1284) (dec_false fact1286) (dec_false fact1287) (dec_false fact1281) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1293) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_true fact1299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow884 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MichaelLine), inferInstance, fact1300, realises884⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1301, fact1302, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1324, fact1325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact1301) (dec_true fact1302) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_true fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1324) (dec_true fact1325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1326, realises894⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1327, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact1327) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1351, realises901⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact140, Shared03.fact144, Shared03.fact121, Shared03.fact145, Shared03.fact111, Shared03.fact147, Shared03.fact137, Shared03.fact77, Shared03.fact127, Shared03.fact79, Shared03.fact85, Shared03.fact102, Shared03.fact93, fact1352, Shared03.fact95, Shared03.fact88, Shared03.fact124, Shared03.fact148, Shared03.fact115, Shared03.fact108, Shared03.fact119, Shared03.fact132, Shared03.fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true Shared03.fact140) (dec_false Shared03.fact144) (dec_false Shared03.fact121) (dec_false Shared03.fact145) (dec_false Shared03.fact111) (dec_false Shared03.fact147) (dec_false Shared03.fact137) (dec_false Shared03.fact77) (dec_false Shared03.fact127) (dec_false Shared03.fact79) (dec_false Shared03.fact85) (dec_true Shared03.fact102) (dec_false Shared03.fact93) (dec_true fact1352) (dec_false Shared03.fact95) (dec_false Shared03.fact88) (dec_false Shared03.fact124) (dec_false Shared03.fact148) (dec_false Shared03.fact115) (dec_false Shared03.fact108) (dec_true Shared03.fact119) (dec_true Shared03.fact132) (dec_true Shared03.fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact143, realises904⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_true fact1359) (dec_true fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1377, realises907⟩
-- 00000000000000000001111: sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1015 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1015 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  Core.mk_realises 7864320 (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1015 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1401, realises1015⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1425, realises1016⟩
-- 00001110000000000001111: sum(metric-fan, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1019 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1019 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  Core.mk_realises 7864432 (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1019 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1449, realises1019⟩
-- 10001110000000000001111: product(metric-fan, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1020 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1020 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  Core.mk_realises 7864433 (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_true fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1020 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1473, realises1020⟩
-- 11001110000000000001111: sum(metric-fan, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1021 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1021 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  Core.mk_realises 7864435 (dec_true fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1021 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1497, realises1021⟩
-- 00000000000010000001111: open-extension(sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1022 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1498, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1022 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  Core.mk_realises 7868416 (dec_false fact1498) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1022 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1522, realises1022⟩
-- 10000000000010000001111: sum(nat-two-tops-alexandrov, open-extension(product(metric-fan, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1023 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1532, fact1534, fact1536, fact1538, fact1540, fact1542, fact1544, fact1546, fact1548, fact1550, fact1551, fact1552, fact1554, fact1556, fact1558, fact1560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1023 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  Core.mk_realises 7868417 (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1532) (dec_false fact1534) (dec_false fact1536) (dec_false fact1538) (dec_false fact1540) (dec_true fact1542) (dec_false fact1544) (dec_false fact1546) (dec_false fact1548) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1554) (dec_true fact1556) (dec_true fact1558) (dec_true fact1560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1023 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1562, realises1023⟩
-- 00001110000010000001111: open-extension(sum(metric-fan, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1026 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1563, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1026 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  Core.mk_realises 7868528 (dec_false fact1563) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1026 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1587, realises1026⟩
-- 10001110000010000001111: open-extension(sum(metric-fan, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1027 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1588, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1027 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  Core.mk_realises 7868529 (dec_true fact1588) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1027 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1612, realises1027⟩
-- 00000000000000010001111: sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1058 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1058 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  Core.mk_realises 7897088 (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1058 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1636, realises1058⟩
-- 10000000000000010001111: sum(metric-fan, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1059 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1059 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  Core.mk_realises 7897089 (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_true fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1059 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1660, realises1059⟩
-- 00001110000000010001111: sum(metric-fan, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1062 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1062 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  Core.mk_realises 7897200 (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1062 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1684, realises1062⟩
-- 00000000000010010001111: open-extension(sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1065 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1685, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1065 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  Core.mk_realises 7901184 (dec_false fact1685) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_false fact1699) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1065 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1709, realises1065⟩
-- 10000000000010010001111: open-extension(sum(metric-fan, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1066 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1710, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1066 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  Core.mk_realises 7901185 (dec_true fact1710) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_true fact1731) (dec_true fact1732) (dec_true fact1733)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1066 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1734, realises1066⟩
-- 00001110000010010001111: open-extension(sum(metric-fan, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1069 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1735, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1069 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  Core.mk_realises 7901296 (dec_false fact1735) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_true fact1740) (dec_true fact1741) (dec_true fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_true fact1748) (dec_false fact1749) (dec_false fact1750) (dec_true fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_true fact1755) (dec_true fact1756) (dec_true fact1757) (dec_true fact1758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1069 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1759, realises1069⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_true fact1764) (dec_true fact1765) (dec_true fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_true fact1772) (dec_false fact1773) (dec_false fact1774) (dec_true fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_true fact1779) (dec_true fact1780) (dec_true fact1781) (dec_true fact1782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1783, realises1070⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared00.fact593, Shared03.fact1228, Shared00.fact579, Shared03.fact1217, Shared00.fact588, Shared00.fact595, Shared03.fact1218, Shared00.fact571, Shared00.fact592, Shared00.fact574, Shared00.fact573, Shared03.fact1219, Shared00.fact582, Shared03.fact1212, Shared03.fact1213, Shared00.fact580, Shared00.fact591, fact1784, Shared00.fact589, Shared03.fact1223, Shared03.fact1233, fact1323, Shared03.fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared00.fact593) (dec_true Shared03.fact1228) (dec_true Shared00.fact579) (dec_true Shared03.fact1217) (dec_true Shared00.fact588) (dec_true Shared00.fact595) (dec_true Shared03.fact1218) (dec_false Shared00.fact571) (dec_false Shared00.fact592) (dec_false Shared00.fact574) (dec_false Shared00.fact573) (dec_false Shared03.fact1219) (dec_false Shared00.fact582) (dec_false Shared03.fact1212) (dec_false Shared03.fact1213) (dec_true Shared00.fact580) (dec_false Shared00.fact591) (dec_true fact1784) (dec_false Shared00.fact589) (dec_true Shared03.fact1223) (dec_true Shared03.fact1233) (dec_true fact1323) (dec_true Shared03.fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared03.fact1250, realises1111⟩
-- 10000000000100000000001: sum(closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1197 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1197 : Core.studyRow ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  Core.mk_realises 4196353 (dec_true fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_true fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_true fact1807)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1808, realises1197⟩
-- 11001000000101000000101: sum(alexandroff-duplicate(cofinite-naturals), long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1241 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) := ⟨fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1241 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)) = (fun i ↦ (5253139 : Nat).testBit i.val) :=
  Core.mk_realises 5253139 (dec_true fact1809) (dec_true fact1810) (dec_false fact1811) (dec_false fact1812) (dec_true fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_true fact1820) (dec_false fact1821) (dec_true fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829) (dec_false fact1830) (dec_true fact1831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)), inferInstance, fact1832, realises1241⟩
-- 11001000000000000000101: sum(sum(alexandroff-duplicate(cofinite-naturals), metric-fan), long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1243 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (T1Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(CompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) := ⟨fact1834, fact1836, fact1838, fact1840, fact1842, fact1844, fact1846, fact1847, fact1848, fact1849, fact1850, fact1852, fact1853, fact1855, fact1856, fact1858, fact1859, fact1860, fact1861, fact1862, fact1864, fact1865, fact1867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1243 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)) = (fun i ↦ (5242899 : Nat).testBit i.val) :=
  Core.mk_realises 5242899 (dec_true fact1834) (dec_true fact1836) (dec_false fact1838) (dec_false fact1840) (dec_true fact1842) (dec_false fact1844) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1852) (dec_false fact1853) (dec_false fact1855) (dec_false fact1856) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_false fact1862) (dec_true fact1864) (dec_false fact1865) (dec_true fact1867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242899 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)), inferInstance, fact1869, realises1243⟩
-- 11001000000000000001111: sum(alexandroff-duplicate(cofinite-naturals), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1244 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) := ⟨fact1833, fact1835, fact1837, fact1839, fact1841, fact1843, fact1845, fact1870, fact1871, fact1872, fact1873, fact1851, fact1874, fact1854, fact1875, fact1857, fact1876, fact1877, fact1878, fact1879, fact1863, fact1880, fact1866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1244 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (7864339 : Nat).testBit i.val) :=
  Core.mk_realises 7864339 (dec_true fact1833) (dec_true fact1835) (dec_false fact1837) (dec_false fact1839) (dec_true fact1841) (dec_false fact1843) (dec_false fact1845) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1851) (dec_false fact1874) (dec_false fact1854) (dec_false fact1875) (dec_false fact1857) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_true fact1879) (dec_true fact1863) (dec_true fact1880) (dec_true fact1866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)), inferInstance, fact1868, realises1244⟩
-- 11001000000010000001111: sum(alexandroff-duplicate(cofinite-naturals), cofinite-point(metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1245 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) := ⟨Shared03.fact1248, Shared03.fact1253, Shared03.fact1237, Shared03.fact1255, Shared03.fact1231, Shared03.fact1256, Shared03.fact1245, fact1881, fact1882, fact1883, fact1884, Shared03.fact1221, Shared03.fact1211, Shared03.fact1239, Shared03.fact1215, Shared03.fact1208, fact1885, Shared03.fact1259, fact1886, Shared03.fact1225, Shared03.fact1235, Shared03.fact1242, Shared03.fact1205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1245 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) = (fun i ↦ (7868435 : Nat).testBit i.val) :=
  Core.mk_realises 7868435 (dec_true Shared03.fact1248) (dec_true Shared03.fact1253) (dec_false Shared03.fact1237) (dec_false Shared03.fact1255) (dec_true Shared03.fact1231) (dec_false Shared03.fact1256) (dec_false Shared03.fact1245) (dec_false fact1881) (dec_false fact1882) (dec_false fact1883) (dec_false fact1884) (dec_false Shared03.fact1221) (dec_true Shared03.fact1211) (dec_false Shared03.fact1239) (dec_false Shared03.fact1215) (dec_false Shared03.fact1208) (dec_false fact1885) (dec_false Shared03.fact1259) (dec_false fact1886) (dec_true Shared03.fact1225) (dec_true Shared03.fact1235) (dec_true Shared03.fact1242) (dec_true Shared03.fact1205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))), inferInstance, Shared03.fact1252, realises1245⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
