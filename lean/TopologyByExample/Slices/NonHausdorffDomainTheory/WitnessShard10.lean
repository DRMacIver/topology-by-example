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
private noncomputable abbrev sp0 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private noncomputable abbrev sp2 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp3 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp6 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp8 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp10 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp11 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp12 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp13 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp17 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp19 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp24 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp25 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp27 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp28 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp30 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp31 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp32 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp33 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp34 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp35 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp38 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp39 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp40 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp42 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp43 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp44 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp45 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp46 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp47 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp48 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp50 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := (CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp55 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp56 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp57 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp58 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp59 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp60 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp61 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp63 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp65 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp66 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp40) :=
  propLogic75 _ _ _ Shared00.fact314 Shared02.fact492 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1 : ¬(T1Space (sp40)) :=
  propLogic76 _ _ _ Shared02.fact495 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic76 _ _ _ Shared02.fact487 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact3 : ¬(T2Space (sp40)) :=
  propLogic74 _ _ _ Shared00.fact318 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp40) :=
  propLogic75 _ _ _ Shared01.fact690 Shared02.fact482 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic76 _ _ _ Shared02.fact498 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic76 _ _ _ Shared02.fact490 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic74 _ _ _ Shared00.fact280 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic74 _ _ _ Shared00.fact315 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic74 _ _ _ Shared00.fact284 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic74 _ _ _ Shared00.fact283 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact12 : CompactSpace (sp40) :=
  propLogic75 _ _ _ Shared01.fact679 Shared02.fact469 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic76 _ _ _ Shared02.fact467 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic74 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic74 _ _ _ Shared00.fact320 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact18 : ¬(Finite (sp40)) :=
  propLogic74 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact19 : ¬(Countable (sp40)) :=
  propLogic76 _ _ _ Shared02.fact480 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp40)) :=
  propLogic74 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp40)) :=
  propLogic74 _ _ _ Shared01.fact699 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact22 : ¬(BaireSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact23 : T0Space (sp40) :=
  propLogic75 _ _ _ Shared01.fact703 Shared02.fact494 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp45) :=
  propLogic75 _ _ _ Shared00.fact314 Shared03.fact589 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp45) :=
  propLogic75 _ _ _ Shared01.fact689 Shared03.fact591 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic76 _ _ _ Shared03.fact583 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp45)) :=
  propLogic74 _ _ _ Shared00.fact318 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp45) :=
  propLogic75 _ _ _ Shared01.fact690 Shared03.fact580 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic76 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic76 _ _ _ Shared03.fact588 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic74 _ _ _ Shared00.fact280 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic74 _ _ _ Shared00.fact315 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic74 _ _ _ Shared00.fact284 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic74 _ _ _ Shared00.fact283 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic74 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : CompactSpace (sp45) :=
  propLogic75 _ _ _ Shared01.fact679 Shared03.fact576 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic74 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp45)) :=
  propLogic74 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic76 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic74 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic74 _ _ _ Shared00.fact320 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp45)) :=
  propLogic74 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp45)) :=
  propLogic76 _ _ _ Shared03.fact579 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp45)) :=
  propLogic74 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp45)) :=
  propLogic74 _ _ _ Shared01.fact699 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp45)) :=
  propLogic74 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp45) :=
  propLogic75 _ _ _ Shared01.fact703 Shared03.fact590 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp58) :=
  propLogic49 _ _ _ Shared00.fact314 Shared03.fact413 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact49 : TopologyByExample.TDSpace (sp36) :=
  propLogic45 _ _ fact48 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty (OnePoint ℚ) := by
  have h103 : Nonempty (OnePoint ℚ) := inferInstance
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h105 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty (sp58) := by
  have h104 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h104
  have h106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h106
  have h102 : Nonempty (sp58) := inferInstance
  exact h102
private theorem fact53 : ¬(T1Space (sp36)) :=
  have _h107 : Nonempty (sp58) := condition52
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h110 : Nonempty (sp58) := condition52
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact55 : ¬(T2Space (sp36)) :=
  have _h113 : Nonempty (sp58) := condition52
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact56 : TopologyByExample.DSpace (sp36) :=
  propLogic45 _ _ Shared01.fact691 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic45 _ _ Shared01.fact706 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact58 : TopologyByExample.SoberSpace (sp36) :=
  propLogic45 _ _ Shared01.fact701 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic43 _ _ Shared01.fact663 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic43 _ _ Shared01.fact698 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact664 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact677 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact686 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact64 : CompactSpace (sp36) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact65 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact696 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact66 : ¬(PrespectralSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact683 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact678 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact697 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h142 : Nonempty (sp58) := condition52
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact70 : ¬(Finite (sp36)) :=
  propLogic43 _ _ Shared01.fact692 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact71 : ¬(Countable (sp36)) :=
  propLogic43 _ _ Shared01.fact687 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact72 : ¬(FirstCountableTopology (sp36)) :=
  propLogic43 _ _ Shared01.fact694 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact73 : ¬(SecondCountableTopology (sp36)) :=
  propLogic43 _ _ Shared01.fact700 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact74 : ¬(BaireSpace (sp36)) :=
  propLogic43 _ _ Shared01.fact676 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact75 : T0Space (sp36) :=
  propLogic45 _ _ Shared01.fact704 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact76 : T1Space (sp58) :=
  propLogic49 _ _ _ Shared01.fact689 Shared03.fact405 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : TopologyByExample.TDSpace (sp30) :=
  propLogic72 _ _ _ Shared00.fact273 Shared01.fact374 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact78 : TopologyByExample.TDSpace (sp24) :=
  propLogic75 _ _ _ Shared01.fact432 fact77 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact79 : T1Space (sp30) :=
  propLogic72 _ _ _ Shared00.fact263 Shared01.fact311 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact80 : T1Space (sp24) :=
  propLogic75 _ _ _ Shared01.fact435 fact79 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic48 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic76 _ _ _ fact81 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact83 : ¬(T2Space (sp30)) :=
  propLogic54 _ _ _ Shared00.fact187 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact84 : ¬(T2Space (sp24)) :=
  propLogic76 _ _ _ fact83 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact85 : TopologyByExample.DSpace (sp30) :=
  propLogic72 _ _ _ Shared00.fact264 Shared01.fact348 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact86 : TopologyByExample.DSpace (sp24) :=
  propLogic75 _ _ _ Shared01.fact423 fact85 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact87 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic72 _ _ _ Shared00.fact277 Shared01.fact344 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact88 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic75 _ _ _ Shared01.fact436 fact87 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact379 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact90 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic76 _ _ _ fact89 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact91 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic74 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic74 _ _ _ Shared01.fact429 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact93 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic74 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact94 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic74 _ _ _ Shared01.fact413 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact95 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact345 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact96 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic76 _ _ _ fact95 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact97 : ¬(CompactSpace (sp24)) :=
  propLogic74 _ _ _ Shared01.fact417 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact98 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact316 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact99 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic76 _ _ _ fact98 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact100 : ¬(PrespectralSpace (sp24)) :=
  propLogic74 _ _ _ Shared01.fact418 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact101 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic72 _ _ _ Shared00.fact253 Shared01.fact334 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic75 _ _ _ Shared01.fact416 fact101 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic74 _ _ _ Shared01.fact427 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact104 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic74 _ _ _ Shared01.fact437 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact105 : ¬(Finite (sp24)) :=
  propLogic74 _ _ _ Shared01.fact425 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact106 : ¬(Countable (sp24)) :=
  propLogic74 _ _ _ Shared01.fact421 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact107 : ¬(FirstCountableTopology (sp30)) :=
  propLogic54 _ _ _ Shared01.fact354 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(FirstCountableTopology (sp24)) :=
  propLogic76 _ _ _ fact107 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact109 : ¬(SecondCountableTopology (sp30)) :=
  propLogic54 _ _ _ Shared01.fact377 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(SecondCountableTopology (sp24)) :=
  propLogic76 _ _ _ fact109 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact111 : ¬(BaireSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact329 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(BaireSpace (sp24)) :=
  propLogic76 _ _ _ fact111 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact113 : T0Space (sp30) :=
  propLogic72 _ _ _ Shared00.fact275 Shared01.fact382 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : T0Space (sp24) :=
  propLogic75 _ _ _ Shared01.fact434 fact113 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp30)))
private theorem fact115 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact432 Shared00.fact314 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact116 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact435 Shared01.fact689 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact117 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact415 Shared00.fact310 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact118 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact318 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact119 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact423 Shared01.fact690 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact120 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact436 Shared00.fact319 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact121 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact431 Shared01.fact684 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact122 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact280 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact315 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact124 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact284 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact125 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact283 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact126 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact127 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic46 _ _ _ Shared01.fact417 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact128 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact129 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact130 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact416 Shared00.fact296 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact131 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact132 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact320 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact133 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact134 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic46 _ _ _ Shared01.fact421 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact135 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact136 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared01.fact699 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact137 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic42 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact138 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic44 _ _ _ Shared01.fact434 Shared01.fact703 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact139 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared00.fact314 Shared02.fact386 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact140 : ¬(T1Space (sp54)) :=
  propLogic54 _ _ _ Shared03.fact500 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact141 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact490 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact142 : ¬(T2Space (sp54)) :=
  propLogic54 _ _ _ Shared03.fact502 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact143 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact479 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact144 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact489 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact145 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact496 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact146 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic48 _ _ _ Shared00.fact280 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact147 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact481 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact148 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic48 _ _ _ Shared00.fact284 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact149 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic48 _ _ _ Shared00.fact283 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact150 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic48 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact151 : CompactSpace (sp54) :=
  propLogic72 _ _ _ Shared01.fact679 Shared03.fact469 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact152 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic48 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact153 : ¬(PrespectralSpace (sp54)) :=
  propLogic48 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact154 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared00.fact296 Shared01.fact155 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact155 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic48 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact156 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact510 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact157 : ¬(Finite (sp54)) :=
  propLogic54 _ _ _ Shared03.fact482 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact158 : ¬(Countable (sp54)) :=
  propLogic54 _ _ _ Shared03.fact477 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact159 : ¬(FirstCountableTopology (sp54)) :=
  propLogic48 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact160 : ¬(SecondCountableTopology (sp54)) :=
  propLogic54 _ _ _ Shared03.fact494 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact161 : ¬(BaireSpace (sp54)) :=
  propLogic48 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact162 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared01.fact703 Shared03.fact488 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact163 : TopologyByExample.TDSpace (sp67) :=
  propLogic44 _ _ _ Shared00.fact314 Shared03.fact358 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact164 : T1Space (sp67) :=
  propLogic44 _ _ _ Shared01.fact689 Shared03.fact328 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact165 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic42 _ _ _ Shared02.fact486 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact166 : ¬(T2Space (sp67)) :=
  propLogic42 _ _ _ Shared02.fact496 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact167 : TopologyByExample.DSpace (sp67) :=
  propLogic44 _ _ _ Shared01.fact690 Shared03.fact329 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact168 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic42 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact169 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic42 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact170 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic42 _ _ _ Shared03.fact326 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic42 _ _ _ Shared03.fact359 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic42 _ _ _ Shared03.fact333 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic42 _ _ _ Shared03.fact332 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact174 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic46 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact175 : CompactSpace (sp67) :=
  propLogic44 _ _ _ Shared01.fact679 Shared03.fact575 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact176 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic46 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact177 : ¬(PrespectralSpace (sp67)) :=
  propLogic46 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact178 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic44 _ _ _ Shared00.fact296 Shared03.fact339 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic46 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic42 _ _ _ Shared02.fact500 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact181 : ¬(Finite (sp67)) :=
  propLogic42 _ _ _ Shared03.fact352 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact182 : ¬(Countable (sp67)) :=
  propLogic42 _ _ _ Shared03.fact348 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact183 : ¬(FirstCountableTopology (sp67)) :=
  propLogic42 _ _ _ Shared03.fact325 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact184 : ¬(SecondCountableTopology (sp67)) :=
  propLogic42 _ _ _ Shared03.fact351 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact185 : ¬(BaireSpace (sp67)) :=
  propLogic46 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact186 : T0Space (sp67) :=
  propLogic44 _ _ _ Shared01.fact703 Shared03.fact364 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact187 : TopologyByExample.TDSpace (sp39) :=
  propLogic75 _ _ _ Shared00.fact314 Shared02.fact455 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact188 : ¬(T1Space (sp39)) :=
  propLogic76 _ _ _ Shared02.fact457 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact449 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact190 : ¬(T2Space (sp39)) :=
  propLogic74 _ _ _ Shared00.fact318 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact191 : TopologyByExample.DSpace (sp39) :=
  propLogic75 _ _ _ Shared01.fact690 Shared02.fact445 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact460 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact454 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact194 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic74 _ _ _ Shared00.fact280 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic74 _ _ _ Shared00.fact315 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic74 _ _ _ Shared00.fact284 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact197 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic74 _ _ _ Shared00.fact283 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact198 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic74 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : CompactSpace (sp39) :=
  propLogic75 _ _ _ Shared01.fact679 Shared02.fact441 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic74 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact201 : ¬(PrespectralSpace (sp39)) :=
  propLogic74 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact202 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact439 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic74 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic74 _ _ _ Shared00.fact320 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(Finite (sp39)) :=
  propLogic74 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : Countable (sp39) :=
  propLogic75 _ _ _ Shared00.fact281 Shared02.fact444 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : ¬(FirstCountableTopology (sp39)) :=
  propLogic74 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : ¬(SecondCountableTopology (sp39)) :=
  propLogic74 _ _ _ Shared01.fact699 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : ¬(BaireSpace (sp39)) :=
  propLogic74 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : T0Space (sp39) :=
  propLogic75 _ _ _ Shared01.fact703 Shared02.fact456 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic74 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact212 : ¬(T1Space (sp31)) :=
  propLogic74 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact213 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic74 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact214 : ¬(T2Space (sp31)) :=
  propLogic74 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact215 : TopologyByExample.DSpace (sp56) :=
  propLogic49 _ _ _ Shared01.fact690 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact216 : TopologyByExample.DSpace (sp31) :=
  propLogic75 _ _ _ Shared03.fact460 fact215 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact217 : TopologyByExample.SoberSpace (sp56) :=
  propLogic49 _ _ _ Shared01.fact684 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact218 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact219 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic75 _ _ _ Shared03.fact462 fact218 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact220 : TopologyByExample.SoberSpace (sp31) :=
  propLogic75 _ _ _ Shared03.fact461 fact217 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact221 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic74 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h451 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h451
private theorem fact223 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h450 : Nonempty (OnePoint ℚ) := condition50
  have _h452 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic53 _ _ _ _ _ Shared00.fact315 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact224 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic76 _ _ _ fact223 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact225 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h457 : Nonempty (OnePoint ℚ) := condition50
  have _h458 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ Shared00.fact284 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact226 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic76 _ _ _ fact225 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact227 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h463 : Nonempty (OnePoint ℚ) := condition50
  have _h464 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ Shared00.fact283 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact228 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic76 _ _ _ fact227 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact229 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h469 : Nonempty (OnePoint ℚ) := condition50
  have _h470 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ Shared01.fact685 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact230 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic76 _ _ _ fact229 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact231 : CompactSpace (sp56) :=
  propLogic49 _ _ _ Shared01.fact679 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact232 : CompactSpace (sp31) :=
  propLogic75 _ _ _ Shared03.fact435 fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact233 : ¬(LocallyCompactSpace (sp56)) :=
  have _h479 : Nonempty (OnePoint ℚ) := condition50
  have _h480 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic56 _ _ _ Shared01.fact681 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact234 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic76 _ _ _ fact233 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact235 : ¬(PrespectralSpace (sp56)) :=
  have _h485 : Nonempty (OnePoint ℚ) := condition50
  have _h486 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ Shared01.fact682 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact236 : ¬(PrespectralSpace (sp31)) :=
  propLogic76 _ _ _ fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact237 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h491 : Nonempty (OnePoint ℚ) := condition50
  have _h492 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic55 _ _ _ _ _ Shared02.fact157 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact238 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic76 _ _ _ fact237 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h497 : Nonempty (OnePoint ℚ) := condition50
  have _h498 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact167 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact240 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic76 _ _ _ fact239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact241 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic74 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact242 : ¬(Finite (sp31)) :=
  propLogic74 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact243 : Countable (sp56) :=
  propLogic49 _ _ _ Shared00.fact281 Shared02.fact162 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact244 : Countable (sp31) :=
  propLogic75 _ _ _ Shared03.fact444 fact243 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact245 : ¬(FirstCountableTopology (sp56)) :=
  have _h511 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic32 _ _ Shared01.fact693 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact246 : ¬(FirstCountableTopology (sp31)) :=
  propLogic76 _ _ _ fact245 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact247 : ¬(SecondCountableTopology (sp56)) :=
  have _h516 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic32 _ _ Shared01.fact699 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact248 : ¬(SecondCountableTopology (sp31)) :=
  propLogic76 _ _ _ fact247 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact249 : ¬(BaireSpace (sp56)) :=
  have _h521 : Nonempty (OnePoint ℚ) := condition50
  have _h522 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic60 _ _ _ _ _ _ _ Shared01.fact675 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact250 : ¬(BaireSpace (sp31)) :=
  propLogic76 _ _ _ fact249 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact251 : T0Space (sp56) :=
  propLogic49 _ _ _ Shared01.fact703 Shared02.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact252 : T0Space (sp31) :=
  propLogic75 _ _ _ Shared03.fact451 fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact253 : TopologyByExample.TDSpace (sp56) :=
  propLogic49 _ _ _ Shared00.fact314 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact254 : ¬(T1Space (sp56)) :=
  have _h532 : Nonempty (OnePoint ℚ) := condition50
  have _h533 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact172 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact255 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h536 : Nonempty (OnePoint ℚ) := condition50
  have _h537 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic57 _ _ _ Shared02.fact166 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact256 : ¬(T2Space (sp56)) :=
  have _h540 : Nonempty (OnePoint ℚ) := condition50
  have _h541 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact173 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h544 : Nonempty (OnePoint ℚ) := condition50
  have _h545 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ Shared00.fact280 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact258 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h548 : Nonempty (OnePoint ℚ) := condition50
  have _h549 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact176 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact259 : ¬(Finite (sp56)) :=
  have _h552 : Nonempty (OnePoint ℚ) := condition50
  have _h553 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact164 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact260 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic54 _ _ _ Shared01.fact314 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact375 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact318 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact317 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact264 : ¬(CompactSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact325 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact265 : ¬(PrespectralSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact337 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic54 _ _ _ Shared01.fact367 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic54 _ _ _ Shared00.fact189 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact268 : ¬(Finite (sp30)) :=
  propLogic54 _ _ _ Shared01.fact350 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact269 : Countable (sp30) :=
  propLogic72 _ _ _ Shared00.fact262 Shared01.fact321 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact270 : TopologyByExample.TDSpace (sp63) :=
  propLogic44 _ _ _ Shared02.fact742 Shared00.fact273 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp65)))
private theorem fact271 : T1Space (sp63) :=
  propLogic44 _ _ _ Shared02.fact733 Shared00.fact263 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp65)))
private theorem fact272 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic42 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact273 : ¬(T2Space (sp63)) :=
  propLogic42 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp65)))
private theorem fact274 : TopologyByExample.DSpace (sp63) :=
  propLogic44 _ _ _ Shared02.fact734 Shared00.fact264 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact275 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic44 _ _ _ Shared01.fact881 Shared00.fact277 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp65)))
private theorem fact276 : TopologyByExample.SoberSpace (sp63) :=
  propLogic44 _ _ _ Shared02.fact739 Shared00.fact272 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp65)))
private theorem fact277 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic0 _ _ Shared00.fact268 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp65)))
private theorem fact278 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic42 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp65)))
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic11 _ _ _ Shared00.fact273 fact277 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact280 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic42 _ _ _ fact279 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp65)))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic6 _ _ _ Shared00.fact262 Shared00.fact271 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp65)))
private theorem fact282 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic42 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic42 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact285 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact13 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact286 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic38 _ _ _ _ _ _ _ _ _ _ fact285 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact287 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic10 _ _ _ Shared00.fact272 fact286 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp65)))
private theorem fact288 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic42 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp65)))
private theorem fact289 : ¬(CompactSpace (sp63)) :=
  propLogic46 _ _ _ Shared01.fact864 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp65)))
private theorem fact290 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic42 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp65)))
private theorem fact291 : ¬(PrespectralSpace (sp65)) :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact292 : ¬(PrespectralSpace (sp63)) :=
  propLogic42 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp65)))
private theorem fact293 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic44 _ _ _ Shared01.fact863 Shared00.fact253 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp65)))
private theorem fact294 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact13 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact295 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic32 _ _ fact295 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact297 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic42 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp65)))
private theorem fact298 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic42 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp65)))
private theorem fact299 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic14 _ _ _ Shared03.fact12 Shared03.fact5 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact300 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact301 : ¬(Finite (sp65)) :=
  propLogic39 _ _ fact300 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact302 : ¬(Finite (sp63)) :=
  propLogic42 _ _ _ fact301 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp65)))
private theorem fact303 : Countable (sp63) :=
  propLogic44 _ _ _ Shared02.fact715 Shared00.fact262 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp65)))
private theorem fact304 : ¬(FirstCountableTopology (sp63)) :=
  propLogic42 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp65)))
private theorem fact305 : ¬(SecondCountableTopology (sp63)) :=
  propLogic42 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp65)))
private theorem fact306 : ¬(BaireSpace (sp63)) :=
  propLogic46 _ _ _ Shared02.fact721 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp65)))
private theorem fact307 : T0Space (sp63) :=
  propLogic44 _ _ _ Shared02.fact745 Shared00.fact275 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp65)))
private theorem fact308 : TopologyByExample.TDSpace (sp61) :=
  propLogic72 _ _ _ Shared00.fact314 Shared02.fact149 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact309 : ¬(T1Space (sp61)) :=
  propLogic54 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact310 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact311 : ¬(T2Space (sp61)) :=
  propLogic54 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic54 _ _ _ Shared03.fact910 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact313 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic54 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact314 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic54 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic48 _ _ _ Shared00.fact280 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact315 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact284 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact318 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact283 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic48 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact320 : CompactSpace (sp61) :=
  propLogic72 _ _ _ Shared01.fact679 Shared03.fact901 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic48 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact322 : ¬(PrespectralSpace (sp61)) :=
  propLogic48 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact323 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic72 _ _ _ Shared00.fact296 Shared03.fact898 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact326 : ¬(Finite (sp61)) :=
  propLogic54 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact327 : Countable (sp61) :=
  propLogic72 _ _ _ Shared00.fact281 Shared03.fact917 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact328 : ¬(FirstCountableTopology (sp61)) :=
  propLogic48 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact329 : ¬(SecondCountableTopology (sp61)) :=
  propLogic48 _ _ _ Shared01.fact699 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact330 : ¬(BaireSpace (sp61)) :=
  propLogic54 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact331 : T0Space (sp61) :=
  propLogic72 _ _ _ Shared01.fact703 Shared03.fact920 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact332 : TopologyByExample.TDSpace (sp66) :=
  propLogic44 _ _ _ Shared00.fact314 Shared03.fact559 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact333 : TopologyByExample.TDSpace (sp53) :=
  propLogic45 _ _ fact332 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty (sp66) := by
  have h705 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h705
  have h704 : Nonempty (sp66) := inferInstance
  exact h704
private theorem fact335 : ¬(T1Space (sp53)) :=
  have _h706 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact336 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h709 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact337 : ¬(T2Space (sp53)) :=
  have _h712 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact338 : TopologyByExample.DSpace (sp66) :=
  propLogic44 _ _ _ Shared01.fact690 Shared03.fact539 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact339 : TopologyByExample.DSpace (sp53) :=
  propLogic45 _ _ fact338 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact340 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic42 _ _ _ Shared03.fact556 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact341 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic43 _ _ fact340 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact342 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic42 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic43 _ _ fact342 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact344 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic42 _ _ _ Shared03.fact783 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact345 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic43 _ _ fact344 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact346 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic42 _ _ _ Shared03.fact825 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic43 _ _ fact346 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic42 _ _ _ Shared03.fact786 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact349 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic43 _ _ fact348 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact350 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic42 _ _ _ Shared03.fact785 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact351 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic43 _ _ fact350 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact352 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic46 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact353 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic43 _ _ fact352 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact354 : CompactSpace (sp53) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact355 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic46 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact356 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic43 _ _ fact355 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact357 : ¬(PrespectralSpace (sp66)) :=
  propLogic46 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact358 : ¬(PrespectralSpace (sp53)) :=
  propLogic43 _ _ fact357 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact359 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic44 _ _ _ Shared00.fact296 Shared03.fact793 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact360 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic45 _ _ fact359 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact361 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic46 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact362 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic43 _ _ fact361 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact363 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h765 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact364 : ¬(Finite (sp66)) :=
  propLogic42 _ _ _ Shared03.fact818 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact365 : ¬(Finite (sp53)) :=
  propLogic43 _ _ fact364 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact366 : Countable (sp66) :=
  propLogic44 _ _ _ Shared00.fact281 Shared03.fact520 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact367 : Countable (sp53) :=
  propLogic45 _ _ fact366 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact368 : ¬(FirstCountableTopology (sp66)) :=
  propLogic46 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact369 : ¬(FirstCountableTopology (sp53)) :=
  propLogic43 _ _ fact368 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact370 : ¬(SecondCountableTopology (sp66)) :=
  propLogic46 _ _ _ Shared01.fact699 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact371 : ¬(SecondCountableTopology (sp53)) :=
  propLogic43 _ _ fact370 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact372 : ¬(BaireSpace (sp66)) :=
  propLogic42 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact373 : ¬(BaireSpace (sp53)) :=
  propLogic43 _ _ fact372 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact374 : T0Space (sp66) :=
  propLogic44 _ _ _ Shared01.fact703 Shared03.fact561 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact375 : T0Space (sp53) :=
  propLogic45 _ _ fact374 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact376 : T1Space (sp66) :=
  propLogic44 _ _ _ Shared01.fact689 Shared03.fact521 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic42 _ _ _ Shared02.fact448 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact378 : ¬(T2Space (sp66)) :=
  propLogic42 _ _ _ Shared02.fact458 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact379 : CompactSpace (sp66) :=
  propLogic44 _ _ _ Shared01.fact679 Shared03.fact528 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic42 _ _ _ Shared02.fact462 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact381 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic46 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact382 : ¬(T1Space (sp60)) :=
  propLogic46 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact383 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic46 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact384 : ¬(T2Space (sp60)) :=
  propLogic46 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact385 : TopologyByExample.DSpace (sp60) :=
  propLogic44 _ _ _ Shared03.fact460 Shared01.fact690 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact386 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic44 _ _ _ Shared03.fact462 Shared00.fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact387 : TopologyByExample.SoberSpace (sp60) :=
  propLogic44 _ _ _ Shared03.fact461 Shared01.fact684 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact388 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic46 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact389 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic42 _ _ _ Shared00.fact315 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact390 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic42 _ _ _ Shared00.fact284 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact391 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic42 _ _ _ Shared00.fact283 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact392 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic42 _ _ _ Shared01.fact685 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact393 : CompactSpace (sp60) :=
  propLogic44 _ _ _ Shared03.fact435 Shared01.fact679 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact394 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic42 _ _ _ Shared01.fact681 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact395 : ¬(PrespectralSpace (sp60)) :=
  propLogic42 _ _ _ Shared01.fact682 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact396 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic44 _ _ _ Shared02.fact883 Shared00.fact296 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact397 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic42 _ _ _ Shared00.fact313 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic46 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact399 : ¬(Finite (sp60)) :=
  propLogic46 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact400 : Countable (sp60) :=
  propLogic44 _ _ _ Shared03.fact444 Shared00.fact281 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact401 : ¬(FirstCountableTopology (sp60)) :=
  propLogic42 _ _ _ Shared01.fact693 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact402 : ¬(SecondCountableTopology (sp60)) :=
  propLogic42 _ _ _ Shared01.fact699 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact403 : ¬(BaireSpace (sp60)) :=
  propLogic42 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact404 : T0Space (sp60) :=
  propLogic44 _ _ _ Shared03.fact451 Shared01.fact703 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact405 : TopologyByExample.TDSpace (sp64) :=
  propLogic45 _ _ Shared00.fact314 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact406 : ¬(T1Space (sp64)) :=
  have _h852 : Nonempty (OnePoint ℚ) := condition50
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h855 : Nonempty (OnePoint ℚ) := condition50
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact408 : ¬(T2Space (sp64)) :=
  have _h858 : Nonempty (OnePoint ℚ) := condition50
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact409 : TopologyByExample.DSpace (sp64) :=
  propLogic45 _ _ Shared01.fact690 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact410 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic45 _ _ Shared00.fact319 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact411 : TopologyByExample.SoberSpace (sp64) :=
  propLogic45 _ _ Shared01.fact684 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact412 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic43 _ _ Shared00.fact280 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic43 _ _ Shared00.fact315 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic43 _ _ Shared00.fact284 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic43 _ _ Shared00.fact283 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact416 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic43 _ _ Shared01.fact685 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact417 : CompactSpace (sp64) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact418 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic43 _ _ Shared01.fact681 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact419 : ¬(PrespectralSpace (sp64)) :=
  propLogic43 _ _ Shared01.fact682 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact420 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic45 _ _ Shared00.fact296 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic43 _ _ Shared00.fact313 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h887 : Nonempty (OnePoint ℚ) := condition50
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact423 : ¬(Finite (sp64)) :=
  propLogic43 _ _ Shared00.fact308 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact424 : Countable (sp64) :=
  propLogic45 _ _ Shared00.fact281 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact425 : ¬(FirstCountableTopology (sp64)) :=
  propLogic43 _ _ Shared01.fact693 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact426 : ¬(SecondCountableTopology (sp64)) :=
  propLogic43 _ _ Shared01.fact699 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact427 : ¬(BaireSpace (sp64)) :=
  propLogic43 _ _ Shared01.fact675 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact428 : T0Space (sp64) :=
  propLogic45 _ _ Shared01.fact703 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact429 : TopologyByExample.TDSpace (sp59) :=
  propLogic44 _ _ _ Shared00.fact314 Shared00.fact273 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact430 : T1Space (sp59) :=
  propLogic44 _ _ _ Shared01.fact689 Shared00.fact263 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic42 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact432 : ¬(T2Space (sp59)) :=
  propLogic42 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact433 : TopologyByExample.DSpace (sp59) :=
  propLogic44 _ _ _ Shared01.fact690 Shared00.fact264 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact434 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic44 _ _ _ Shared00.fact319 Shared00.fact277 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact435 : TopologyByExample.SoberSpace (sp59) :=
  propLogic44 _ _ _ Shared01.fact684 Shared00.fact272 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact436 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic42 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic42 _ _ _ fact279 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic42 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic42 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact440 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic42 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact441 : CompactSpace (sp59) :=
  propLogic44 _ _ _ Shared01.fact679 Shared00.fact254 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact442 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic42 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact443 : ¬(PrespectralSpace (sp59)) :=
  propLogic42 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact444 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic44 _ _ _ Shared00.fact296 Shared00.fact253 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic42 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic42 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact447 : ¬(Finite (sp59)) :=
  propLogic42 _ _ _ fact301 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact448 : Countable (sp59) :=
  propLogic44 _ _ _ Shared00.fact281 Shared00.fact262 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact449 : ¬(FirstCountableTopology (sp59)) :=
  propLogic42 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact450 : ¬(SecondCountableTopology (sp59)) :=
  propLogic42 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact451 : ¬(BaireSpace (sp59)) :=
  propLogic46 _ _ _ Shared01.fact675 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact452 : T0Space (sp59) :=
  propLogic44 _ _ _ Shared01.fact703 Shared00.fact275 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact453 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic74 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact454 : ¬(T1Space (sp26)) :=
  propLogic74 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic74 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact456 : ¬(T2Space (sp26)) :=
  propLogic74 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact457 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition458 : Nonempty (CofiniteTopology ℕ) := by
  have h960 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h960
  have h959 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h960
    exact (inferInstance))
  exact h959
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition459 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := by
  have h962 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
  exact h962
private theorem fact460 : ¬(TopologyByExample.DSpace (sp52)) :=
  have _h961 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h963 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic54 _ _ _ fact457 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact461 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic76 _ _ _ fact460 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact462 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  have _h968 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h969 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic53 _ _ _ _ _ Shared03.fact556 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact463 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic76 _ _ _ fact462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact464 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  have _h974 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h975 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic48 _ _ _ Shared03.fact557 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact465 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic76 _ _ _ fact464 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact466 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic74 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact467 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h982 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h983 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic53 _ _ _ _ _ Shared03.fact825 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic76 _ _ _ fact467 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h988 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h989 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic48 _ _ _ Shared03.fact786 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact470 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic76 _ _ _ fact469 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact471 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h994 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h995 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic48 _ _ _ Shared03.fact785 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic76 _ _ _ fact471 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact473 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
private theorem fact474 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact475 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact474 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact476 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic49 _ _ _ Shared03.fact535 fact475 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact477 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact442 fact476 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact478 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
private theorem fact479 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact480 : CompactSpace (sp52) :=
  propLogic49 _ _ _ Shared03.fact528 fact479 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact481 : CompactSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact435 fact480 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact482 : LocallyCompactSpace (sp52) :=
  propLogic49 _ _ _ Shared03.fact534 fact474 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact483 : LocallyCompactSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact441 fact482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact484 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact485 : PrespectralSpace (sp52) :=
  propLogic49 _ _ _ Shared03.fact532 fact484 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact486 : PrespectralSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact438 fact485 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact487 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic49 _ _ _ Shared03.fact531 fact478 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact488 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic1 _ _ fact487 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp52)))
private theorem fact489 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic75 _ _ _ Shared02.fact883 fact488 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact490 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact432 fact487 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact491 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic74 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact492 : ¬(Finite (sp26)) :=
  propLogic74 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact493 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
private theorem fact494 : ¬(Countable (sp52)) :=
  have _h1036 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1037 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic54 _ _ _ fact493 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact495 : ¬(Countable (sp26)) :=
  propLogic76 _ _ _ fact494 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact496 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact497 : FirstCountableTopology (sp52) :=
  propLogic49 _ _ _ Shared03.fact544 fact496 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact498 : FirstCountableTopology (sp26) :=
  propLogic75 _ _ _ Shared03.fact486 fact497 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact499 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
private theorem fact500 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic111 _ _ _ _ fact499 fact478 fact493 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact501 : ¬(SecondCountableTopology (sp52)) :=
  have _h1050 : Nonempty (CofiniteTopology ℕ) := condition458
  propLogic32 _ _ fact500 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact502 : ¬(SecondCountableTopology (sp26)) :=
  propLogic76 _ _ _ fact501 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact503 : ¬(BaireSpace (sp52)) :=
  have _h1055 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1056 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic60 _ _ _ _ _ _ _ Shared03.fact524 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact504 : ¬(BaireSpace (sp26)) :=
  propLogic76 _ _ _ fact503 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact505 : T0Space (sp52) :=
  propLogic49 _ _ _ Shared03.fact561 fact499 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact506 : T0Space (sp26) :=
  propLogic75 _ _ _ Shared03.fact451 fact505 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact507 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic7 _ _ _ fact499 fact473 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact508 : TopologyByExample.TDSpace (sp52) :=
  propLogic49 _ _ _ Shared03.fact559 fact507 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact509 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
private theorem fact510 : ¬(T1Space (sp52)) :=
  have _h1068 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1069 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic54 _ _ _ fact509 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact511 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1072 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1073 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic56 _ _ _ Shared02.fact448 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact512 : ¬(T2Space (sp52)) :=
  have _h1076 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1077 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic48 _ _ _ Shared02.fact458 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact513 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1080 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1081 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic48 _ _ _ Shared03.fact783 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact514 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1084 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1085 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic48 _ _ _ Shared02.fact462 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact515 : ¬(Finite (sp52)) :=
  have _h1088 : Nonempty (CofiniteTopology ℕ) := condition458
  have _h1089 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  propLogic48 _ _ _ Shared03.fact818 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact516 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic46 _ _ _ Shared03.fact743 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact517 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic42 _ _ _ fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact518 : ¬(T1Space (sp13)) :=
  propLogic46 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact519 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic46 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact520 : ¬(T2Space (sp13)) :=
  propLogic46 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact521 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic46 _ _ _ Shared03.fact910 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact522 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic46 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact523 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic46 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact524 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic46 _ _ _ Shared03.fact744 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact525 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic42 _ _ _ fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact526 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
private theorem fact527 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact768 fact526 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact528 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic44 _ _ _ Shared03.fact915 fact527 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact529 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic46 _ _ _ Shared03.fact747 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact530 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic42 _ _ _ fact529 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact531 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic46 _ _ _ Shared03.fact746 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact532 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic42 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact533 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact756 fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact534 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic44 _ _ _ Shared03.fact908 fact533 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact535 : CompactSpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact902 fact479 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact536 : CompactSpace (sp13) :=
  propLogic44 _ _ _ Shared03.fact901 fact535 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact537 : LocallyCompactSpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact755 fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact538 : LocallyCompactSpace (sp13) :=
  propLogic44 _ _ _ Shared03.fact907 fact537 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact539 : PrespectralSpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact754 fact484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact540 : PrespectralSpace (sp13) :=
  propLogic44 _ _ _ Shared03.fact904 fact539 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact541 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact542 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact899 fact541 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact543 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic44 _ _ _ Shared03.fact898 fact542 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact544 : TopologicalSpace.NoetherianSpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact753 fact478 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact545 : TopologicalSpace.NoetherianSpace (sp13) :=
  propLogic44 _ _ _ Shared03.fact897 fact544 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic46 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact547 : ¬(Finite (sp13)) :=
  propLogic46 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact548 : ¬(Countable (sp34)) :=
  propLogic42 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact549 : ¬(Countable (sp13)) :=
  propLogic42 _ _ _ fact548 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact550 : FirstCountableTopology (sp34) :=
  propLogic44 _ _ _ Shared03.fact761 fact496 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact551 : FirstCountableTopology (sp13) :=
  propLogic44 _ _ _ Shared03.fact912 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact552 : ¬(SecondCountableTopology (sp34)) :=
  propLogic42 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact553 : ¬(SecondCountableTopology (sp13)) :=
  propLogic42 _ _ _ fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact554 : ¬(BaireSpace (sp13)) :=
  propLogic46 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact555 : T0Space (sp34) :=
  propLogic44 _ _ _ Shared03.fact742 fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact556 : T0Space (sp13) :=
  propLogic44 _ _ _ Shared03.fact920 fact555 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact557 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic46 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact558 : ¬(T1Space (sp18)) :=
  propLogic46 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact559 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic46 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact560 : ¬(T2Space (sp18)) :=
  propLogic46 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact561 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic48 _ _ _ Shared03.fact910 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact562 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic42 _ _ _ fact561 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact563 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic48 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact564 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic42 _ _ _ fact563 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact565 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic48 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact566 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic42 _ _ _ fact565 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact567 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic46 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact568 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact915 fact526 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact569 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic44 _ _ _ Shared02.fact903 fact568 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact570 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact571 : TopologyByExample.BSpace (sp43) :=
  propLogic72 _ _ _ Shared02.fact130 fact570 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact572 : TopologyByExample.BSpace (sp18) :=
  propLogic44 _ _ _ Shared03.fact437 fact571 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact573 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact574 : TopologyByExample.CSpace (sp43) :=
  propLogic72 _ _ _ Shared02.fact132 fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact575 : TopologyByExample.CSpace (sp18) :=
  propLogic44 _ _ _ Shared03.fact440 fact574 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact576 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact908 fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact577 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic44 _ _ _ Shared03.fact442 fact576 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact578 : CompactSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact901 fact479 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact579 : CompactSpace (sp18) :=
  propLogic44 _ _ _ Shared03.fact435 fact578 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact580 : LocallyCompactSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact907 fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact581 : LocallyCompactSpace (sp18) :=
  propLogic44 _ _ _ Shared03.fact441 fact580 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact582 : PrespectralSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact904 fact484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact583 : PrespectralSpace (sp18) :=
  propLogic44 _ _ _ Shared03.fact438 fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact584 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact898 fact541 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact585 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic44 _ _ _ Shared02.fact883 fact584 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact586 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic72 _ _ _ Shared03.fact897 fact478 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact587 : TopologicalSpace.NoetherianSpace (sp18) :=
  propLogic44 _ _ _ Shared03.fact432 fact586 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact588 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic46 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact589 : ¬(Finite (sp18)) :=
  propLogic46 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact590 : ¬(Countable (sp43)) :=
  propLogic54 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact591 : ¬(Countable (sp18)) :=
  propLogic42 _ _ _ fact590 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact592 : FirstCountableTopology (sp43) :=
  propLogic72 _ _ _ Shared03.fact912 fact496 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact593 : FirstCountableTopology (sp18) :=
  propLogic44 _ _ _ Shared03.fact486 fact592 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact594 : ¬(SecondCountableTopology (sp43)) :=
  propLogic54 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact595 : ¬(SecondCountableTopology (sp18)) :=
  propLogic42 _ _ _ fact594 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact596 : ¬(BaireSpace (sp43)) :=
  propLogic48 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact597 : ¬(BaireSpace (sp18)) :=
  propLogic42 _ _ _ fact596 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact598 : T0Space (sp43) :=
  propLogic72 _ _ _ Shared03.fact920 fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact599 : T0Space (sp18) :=
  propLogic44 _ _ _ Shared03.fact451 fact598 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact600 : TopologyByExample.TDSpace (sp43) :=
  propLogic72 _ _ _ Shared02.fact149 fact507 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact601 : ¬(T1Space (sp43)) :=
  propLogic48 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic48 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact603 : ¬(T2Space (sp43)) :=
  propLogic48 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact604 : AlexandrovDiscrete (sp43) :=
  propLogic72 _ _ _ Shared03.fact906 fact473 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic48 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact606 : ¬(Finite (sp43)) :=
  propLogic48 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact607 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact105 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact608 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic76 _ _ _ fact607 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact609 : ¬(T1Space (sp5)) :=
  propLogic74 _ _ _ Shared02.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact610 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact615 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact611 : ¬(T2Space (sp5)) :=
  propLogic74 _ _ _ Shared02.fact636 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact612 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic46 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact613 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic76 _ _ _ fact612 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact614 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact110 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic76 _ _ _ fact614 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact103 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact617 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic76 _ _ _ fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic42 _ _ _ Shared01.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact619 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic76 _ _ _ fact618 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact620 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic44 _ _ _ fact526 Shared01.fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact621 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic75 _ _ _ Shared01.fact459 fact620 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact77 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact623 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic76 _ _ _ fact622 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact79 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact625 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic76 _ _ _ fact624 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact626 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact88 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact627 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic76 _ _ _ fact626 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact628 : ¬(CompactSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact629 : ¬(CompactSpace (sp5)) :=
  propLogic76 _ _ _ fact628 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact630 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact631 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic76 _ _ _ fact630 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact632 : ¬(PrespectralSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact87 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact633 : ¬(PrespectralSpace (sp5)) :=
  propLogic76 _ _ _ fact632 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact634 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact635 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact625 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact636 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact637 : ¬(Finite (sp5)) :=
  propLogic74 _ _ _ Shared01.fact451 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact638 : ¬(Countable (sp20)) :=
  propLogic46 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact639 : ¬(Countable (sp5)) :=
  propLogic76 _ _ _ fact638 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact640 : ¬(FirstCountableTopology (sp20)) :=
  propLogic42 _ _ _ Shared01.fact91 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact641 : ¬(FirstCountableTopology (sp5)) :=
  propLogic76 _ _ _ fact640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact642 : ¬(SecondCountableTopology (sp20)) :=
  propLogic42 _ _ _ Shared01.fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact643 : ¬(SecondCountableTopology (sp5)) :=
  propLogic76 _ _ _ fact642 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact644 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
private theorem fact645 : BaireSpace (sp20) :=
  propLogic44 _ _ _ fact644 Shared01.fact78 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact646 : BaireSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact601 fact645 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact647 : T0Space (sp20) :=
  propLogic44 _ _ _ fact499 Shared01.fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact648 : T0Space (sp5) :=
  propLogic75 _ _ _ Shared03.fact633 fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp20)))
private theorem fact649 : TopologyByExample.TDSpace (sp10) :=
  propLogic44 _ _ _ Shared00.fact273 Shared00.fact503 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact650 : ¬(T1Space (sp10)) :=
  propLogic42 _ _ _ Shared00.fact506 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic46 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact652 : ¬(T2Space (sp10)) :=
  propLogic46 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact653 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic42 _ _ _ Shared00.fact483 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic42 _ _ _ Shared00.fact509 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic42 _ _ _ Shared00.fact500 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact656 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic46 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic46 _ _ _ fact279 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic46 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic46 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact660 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic46 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact661 : CompactSpace (sp10) :=
  propLogic44 _ _ _ Shared00.fact254 Shared00.fact472 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact662 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic46 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact663 : ¬(PrespectralSpace (sp10)) :=
  propLogic46 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact664 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic42 _ _ _ Shared00.fact470 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic46 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic46 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact667 : ¬(Finite (sp10)) :=
  propLogic46 _ _ _ fact301 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact668 : ¬(Countable (sp10)) :=
  propLogic42 _ _ _ Shared00.fact481 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact669 : ¬(FirstCountableTopology (sp10)) :=
  propLogic46 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact670 : ¬(SecondCountableTopology (sp10)) :=
  propLogic46 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact671 : BaireSpace (sp10) :=
  propLogic44 _ _ _ Shared00.fact251 Shared00.fact468 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact672 : T0Space (sp10) :=
  propLogic44 _ _ _ Shared00.fact275 Shared00.fact504 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact673 : TopologyByExample.TDSpace (sp37) :=
  propLogic49 _ _ _ Shared00.fact273 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact674 : TopologyByExample.TDSpace (sp25) :=
  propLogic44 _ _ _ Shared03.fact358 fact673 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty (sp65) := by
  have h1407 : Nonempty (sp65) := inferInstance
  exact h1407
private theorem fact676 : ¬(T1Space (sp37)) :=
  have _h1408 : Nonempty (sp65) := condition675
  have _h1409 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact172 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact677 : ¬(T1Space (sp25)) :=
  propLogic42 _ _ _ fact676 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic46 _ _ _ Shared02.fact486 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact679 : ¬(T2Space (sp25)) :=
  propLogic46 _ _ _ Shared02.fact496 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact680 : TopologyByExample.DSpace (sp37) :=
  propLogic49 _ _ _ Shared00.fact264 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact681 : TopologyByExample.DSpace (sp25) :=
  propLogic44 _ _ _ Shared03.fact329 fact680 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact682 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact683 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact684 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic46 _ _ _ Shared03.fact326 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact685 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact359 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact686 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact333 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact687 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact332 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact688 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  have _h1434 : Nonempty (sp65) := condition675
  have _h1435 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ fact287 («conditional_rule.product-core-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact689 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic42 _ _ _ fact688 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact690 : CompactSpace (sp37) :=
  propLogic49 _ _ _ Shared00.fact254 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact691 : CompactSpace (sp25) :=
  propLogic44 _ _ _ Shared03.fact575 fact690 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact692 : ¬(LocallyCompactSpace (sp37)) :=
  have _h1444 : Nonempty (sp65) := condition675
  have _h1445 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic56 _ _ _ fact286 («conditional_rule.product-locally-compact-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact693 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic42 _ _ _ fact692 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact694 : ¬(PrespectralSpace (sp37)) :=
  have _h1450 : Nonempty (sp65) := condition675
  have _h1451 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ fact291 («conditional_rule.product-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact695 : ¬(PrespectralSpace (sp25)) :=
  propLogic42 _ _ _ fact694 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact696 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h1456 : Nonempty (sp65) := condition675
  have _h1457 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic55 _ _ _ _ _ Shared02.fact157 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact697 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic42 _ _ _ fact696 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h1462 : Nonempty (sp65) := condition675
  have _h1463 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact167 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact699 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic42 _ _ _ fact698 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact700 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic46 _ _ _ Shared02.fact500 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact701 : ¬(Finite (sp25)) :=
  propLogic46 _ _ _ Shared03.fact352 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact702 : ¬(Countable (sp25)) :=
  propLogic46 _ _ _ Shared03.fact348 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact703 : ¬(FirstCountableTopology (sp25)) :=
  propLogic46 _ _ _ Shared03.fact325 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact704 : ¬(SecondCountableTopology (sp25)) :=
  propLogic46 _ _ _ Shared03.fact351 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact705 : BaireSpace (sp37) :=
  have _h1478 : Nonempty (sp65) := condition675
  have _h1479 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic50 _ _ _ _ _ _ _ Shared00.fact251 Shared02.fact160 Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact706 : BaireSpace (sp25) :=
  propLogic44 _ _ _ Shared03.fact335 fact705 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact707 : T0Space (sp37) :=
  propLogic49 _ _ _ Shared00.fact275 Shared02.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact708 : T0Space (sp25) :=
  propLogic44 _ _ _ Shared03.fact364 fact707 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact709 : TopologyByExample.TDSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact273 Shared03.fact413 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact710 : TopologyByExample.TDSpace (sp28) :=
  propLogic44 _ _ _ Shared03.fact358 fact709 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact711 : T1Space (sp42) :=
  propLogic49 _ _ _ Shared00.fact263 Shared03.fact405 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact712 : T1Space (sp28) :=
  propLogic44 _ _ _ Shared03.fact328 fact711 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact713 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic46 _ _ _ Shared02.fact486 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact714 : ¬(T2Space (sp28)) :=
  propLogic46 _ _ _ Shared02.fact496 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact715 : TopologyByExample.DSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact264 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact716 : TopologyByExample.DSpace (sp28) :=
  propLogic44 _ _ _ Shared03.fact329 fact715 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact717 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic46 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact718 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic46 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact719 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic46 _ _ _ Shared03.fact326 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact720 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic46 _ _ _ Shared03.fact359 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact721 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic46 _ _ _ Shared03.fact333 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact722 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic46 _ _ _ Shared03.fact332 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact723 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  have _h1516 : Nonempty (sp65) := condition675
  have _h1517 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic48 _ _ _ fact287 («conditional_rule.product-core-compact» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact724 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic42 _ _ _ fact723 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact725 : CompactSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact254 Shared03.fact529 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact726 : CompactSpace (sp28) :=
  propLogic44 _ _ _ Shared03.fact575 fact725 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact727 : ¬(LocallyCompactSpace (sp42)) :=
  have _h1526 : Nonempty (sp65) := condition675
  have _h1527 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic56 _ _ _ fact286 («conditional_rule.product-locally-compact-factors» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact728 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic42 _ _ _ fact727 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact729 : ¬(PrespectralSpace (sp42)) :=
  have _h1532 : Nonempty (sp65) := condition675
  have _h1533 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic48 _ _ _ fact291 («conditional_rule.product-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact730 : ¬(PrespectralSpace (sp28)) :=
  propLogic42 _ _ _ fact729 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact731 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  have _h1538 : Nonempty (sp65) := condition675
  have _h1539 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic55 _ _ _ _ _ Shared03.fact398 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact732 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic42 _ _ _ fact731 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h1544 : Nonempty (sp65) := condition675
  have _h1545 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact551 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic42 _ _ _ fact733 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic46 _ _ _ Shared02.fact500 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact736 : ¬(Finite (sp28)) :=
  propLogic46 _ _ _ Shared03.fact352 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact737 : ¬(Countable (sp28)) :=
  propLogic46 _ _ _ Shared03.fact348 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact738 : ¬(FirstCountableTopology (sp28)) :=
  propLogic46 _ _ _ Shared03.fact325 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact739 : ¬(SecondCountableTopology (sp28)) :=
  propLogic46 _ _ _ Shared03.fact351 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact740 : BaireSpace (sp42) :=
  have _h1560 : Nonempty (sp65) := condition675
  have _h1561 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic50 _ _ _ _ _ _ _ Shared00.fact251 Shared03.fact402 Shared03.fact571 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact741 : BaireSpace (sp28) :=
  propLogic44 _ _ _ Shared03.fact335 fact740 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact742 : T0Space (sp42) :=
  propLogic49 _ _ _ Shared00.fact275 Shared03.fact415 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact743 : T0Space (sp28) :=
  propLogic44 _ _ _ Shared03.fact364 fact742 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp42)))
private theorem fact744 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic74 _ _ _ Shared02.fact536 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact745 : ¬(T1Space (sp22)) :=
  propLogic74 _ _ _ Shared02.fact539 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact746 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1574 : Nonempty (sp65) := condition675
  have _h1575 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic57 _ _ _ Shared03.fact548 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact747 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic76 _ _ _ fact746 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact748 : ¬(T2Space (sp42)) :=
  have _h1580 : Nonempty (sp65) := condition675
  have _h1581 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact564 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact749 : ¬(T2Space (sp22)) :=
  propLogic76 _ _ _ fact748 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact750 : TopologyByExample.DSpace (sp22) :=
  propLogic75 _ _ _ Shared02.fact524 fact715 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact751 : TopologyByExample.SoberSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact272 Shared03.fact570 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact752 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic2 _ _ fact751 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp42)))
private theorem fact753 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic75 _ _ _ Shared02.fact512 fact752 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact754 : TopologyByExample.SoberSpace (sp22) :=
  propLogic75 _ _ _ Shared02.fact511 fact751 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact755 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h1596 : Nonempty (sp65) := condition675
  have _h1597 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact514 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact756 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic76 _ _ _ fact755 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h1602 : Nonempty (sp65) := condition675
  have _h1603 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic58 _ _ _ _ _ Shared03.fact553 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic76 _ _ _ fact757 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h1608 : Nonempty (sp65) := condition675
  have _h1609 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact518 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact760 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic76 _ _ _ fact759 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact761 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h1614 : Nonempty (sp65) := condition675
  have _h1615 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact517 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact762 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic76 _ _ _ fact761 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact763 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic76 _ _ _ fact723 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact764 : CompactSpace (sp22) :=
  propLogic75 _ _ _ Shared02.fact517 fact725 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact765 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic76 _ _ _ fact727 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact766 : ¬(PrespectralSpace (sp22)) :=
  propLogic76 _ _ _ fact729 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact767 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic76 _ _ _ fact731 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact768 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic76 _ _ _ fact733 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1632 : Nonempty (sp65) := condition675
  have _h1633 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact512 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact770 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic76 _ _ _ fact769 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact771 : ¬(Finite (sp42)) :=
  have _h1638 : Nonempty (sp65) := condition675
  have _h1639 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact541 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact772 : ¬(Finite (sp22)) :=
  propLogic76 _ _ _ fact771 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact773 : ¬(Countable (sp42)) :=
  have _h1644 : Nonempty (sp65) := condition675
  have _h1645 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic54 _ _ _ Shared03.fact537 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact774 : ¬(Countable (sp22)) :=
  propLogic76 _ _ _ fact773 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact775 : ¬(FirstCountableTopology (sp42)) :=
  have _h1650 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic32 _ _ Shared00.fact268 («conditional_rule.product-first-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact776 : ¬(FirstCountableTopology (sp22)) :=
  propLogic76 _ _ _ fact775 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact777 : ¬(SecondCountableTopology (sp42)) :=
  have _h1655 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic32 _ _ Shared00.fact271 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact778 : ¬(SecondCountableTopology (sp22)) :=
  propLogic76 _ _ _ fact777 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact779 : BaireSpace (sp22) :=
  propLogic75 _ _ _ Shared01.fact886 fact740 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact780 : T0Space (sp22) :=
  propLogic75 _ _ _ Shared02.fact523 fact742 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact781 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic43 _ _ fact608 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition782 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1666 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition783 : Nonempty (sp5) := by
  have h1667 : Nonempty TopologyByExample.PosetTwoZeros := condition782
  let : Nonempty TopologyByExample.PosetTwoZeros := h1667
  have h1665 : Nonempty (sp5) := inferInstance
  exact h1665
private theorem fact784 : ¬(T1Space (sp1)) :=
  have _h1668 : Nonempty (sp5) := condition783
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1671 : Nonempty (sp5) := condition783
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact786 : ¬(T2Space (sp1)) :=
  have _h1674 : Nonempty (sp5) := condition783
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact787 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic43 _ _ fact613 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic43 _ _ fact615 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic43 _ _ fact617 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic43 _ _ fact619 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact791 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic45 _ _ fact621 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic43 _ _ fact623 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic43 _ _ fact625 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact794 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic43 _ _ fact627 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact795 : CompactSpace (sp1) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact796 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic43 _ _ fact631 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact797 : ¬(PrespectralSpace (sp1)) :=
  propLogic43 _ _ fact633 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact798 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic43 _ _ fact634 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic43 _ _ fact635 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1703 : Nonempty (sp5) := condition783
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact801 : ¬(Finite (sp1)) :=
  propLogic43 _ _ fact637 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact802 : ¬(Countable (sp1)) :=
  propLogic43 _ _ fact639 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact803 : ¬(FirstCountableTopology (sp1)) :=
  propLogic43 _ _ fact641 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact804 : ¬(SecondCountableTopology (sp1)) :=
  propLogic43 _ _ fact643 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact805 : BaireSpace (sp1) :=
  propLogic45 _ _ fact646 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact806 : T0Space (sp1) :=
  propLogic45 _ _ fact648 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact807 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic46 _ _ _ Shared01.fact991 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact808 : ¬(T1Space (sp0)) :=
  propLogic46 _ _ _ Shared01.fact993 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact809 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic46 _ _ _ Shared01.fact985 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact810 : ¬(T2Space (sp0)) :=
  propLogic46 _ _ _ Shared01.fact995 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact811 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact877 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact890 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact813 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact885 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact814 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic46 _ _ _ Shared01.fact959 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact815 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact989 Shared03.fact883 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact816 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic46 _ _ _ Shared01.fact962 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact817 : TopologyByExample.CSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact970 Shared03.fact872 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact818 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact978 Shared03.fact875 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact819 : ¬(CompactSpace (sp0)) :=
  propLogic46 _ _ _ Shared01.fact975 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact820 : LocallyCompactSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact986 Shared03.fact881 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact821 : ¬(PrespectralSpace (sp0)) :=
  propLogic46 _ _ _ Shared01.fact976 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact822 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact873 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact823 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic46 _ _ _ Shared01.fact987 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact824 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic46 _ _ _ Shared01.fact997 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact825 : ¬(Finite (sp0)) :=
  propLogic46 _ _ _ Shared01.fact980 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact826 : ¬(Countable (sp0)) :=
  propLogic46 _ _ _ Shared01.fact979 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact827 : ¬(FirstCountableTopology (sp0)) :=
  propLogic42 _ _ _ Shared03.fact879 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact828 : ¬(SecondCountableTopology (sp0)) :=
  propLogic46 _ _ _ Shared01.fact990 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact829 : BaireSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact969 Shared03.fact871 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact830 : T0Space (sp0) :=
  propLogic44 _ _ _ Shared01.fact992 Shared03.fact887 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact831 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic76 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact832 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic76 _ _ _ fact831 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact833 : ¬(T1Space (sp17)) :=
  propLogic76 _ _ _ Shared03.fact662 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact834 : ¬(T1Space (sp8)) :=
  propLogic76 _ _ _ fact833 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic76 _ _ _ Shared03.fact654 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic76 _ _ _ fact835 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact837 : ¬(T2Space (sp17)) :=
  propLogic76 _ _ _ Shared03.fact663 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact838 : ¬(T2Space (sp8)) :=
  propLogic76 _ _ _ fact837 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact839 : TopologyByExample.DSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact954 Shared03.fact651 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact840 : TopologyByExample.DSpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact94 fact839 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact841 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact956 Shared03.fact664 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact842 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact103 fact841 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact843 : TopologyByExample.SoberSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact955 Shared03.fact659 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact844 : TopologyByExample.SoberSpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact100 fact843 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact845 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic76 _ _ _ Shared03.fact644 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact846 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic76 _ _ _ fact845 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact847 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact969 Shared03.fact657 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact848 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact98 fact847 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact849 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic74 _ _ _ Shared03.fact950 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact850 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic76 _ _ _ fact849 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact851 : TopologyByExample.CSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact952 Shared03.fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact852 : TopologyByExample.CSpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact80 fact851 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact853 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact963 Shared03.fact649 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact854 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact91 fact853 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact855 : ¬(CompactSpace (sp8)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact856 : LocallyCompactSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact953 Shared03.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact857 : LocallyCompactSpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact90 fact856 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact858 : ¬(PrespectralSpace (sp17)) :=
  propLogic74 _ _ _ Shared03.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact859 : ¬(PrespectralSpace (sp8)) :=
  propLogic76 _ _ _ fact858 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact860 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic76 _ _ _ Shared03.fact647 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact861 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic76 _ _ _ fact860 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact862 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic76 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact864 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic76 _ _ _ fact863 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact865 : ¬(Finite (sp8)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact866 : ¬(Countable (sp8)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact867 : ¬(FirstCountableTopology (sp17)) :=
  propLogic76 _ _ _ Shared03.fact653 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact868 : ¬(FirstCountableTopology (sp8)) :=
  propLogic76 _ _ _ fact867 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact869 : ¬(SecondCountableTopology (sp8)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact870 : BaireSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact957 Shared03.fact645 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact871 : BaireSpace (sp8) :=
  propLogic75 _ _ _ Shared03.fact79 fact870 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact872 : T0Space (sp17) :=
  propLogic75 _ _ _ Shared03.fact973 Shared03.fact661 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact873 : T0Space (sp8) :=
  propLogic75 _ _ _ Shared03.fact101 fact872 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp17)))
private theorem fact874 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic42 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact875 : ¬(T1Space (sp2)) :=
  propLogic42 _ _ _ Shared02.fact431 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact876 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic42 _ _ _ Shared02.fact422 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact877 : ¬(T2Space (sp2)) :=
  propLogic42 _ _ _ Shared02.fact432 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact878 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic42 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact879 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic42 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact880 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic42 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact881 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic42 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact882 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic42 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact883 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic46 _ _ _ Shared02.fact689 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact884 : TopologyByExample.CSpace (sp2) :=
  propLogic44 _ _ _ Shared02.fact696 Shared02.fact412 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact885 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic44 _ _ _ Shared02.fact702 Shared02.fact417 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact886 : CompactSpace (sp2) :=
  propLogic44 _ _ _ Shared02.fact699 Shared02.fact415 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact887 : LocallyCompactSpace (sp2) :=
  propLogic44 _ _ _ Shared02.fact706 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact888 : ¬(PrespectralSpace (sp2)) :=
  propLogic46 _ _ _ Shared02.fact700 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact889 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic46 _ _ _ Shared02.fact697 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact890 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic46 _ _ _ Shared02.fact707 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact891 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic42 _ _ _ Shared02.fact434 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact892 : ¬(Finite (sp2)) :=
  propLogic42 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact893 : ¬(Countable (sp2)) :=
  propLogic42 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact894 : ¬(FirstCountableTopology (sp2)) :=
  propLogic42 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact895 : ¬(SecondCountableTopology (sp2)) :=
  propLogic42 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact896 : BaireSpace (sp2) :=
  propLogic44 _ _ _ Shared02.fact695 Shared02.fact411 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact897 : T0Space (sp2) :=
  propLogic44 _ _ _ Shared02.fact711 Shared02.fact430 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact898 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact886 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact899 : ¬(T1Space (sp4)) :=
  propLogic76 _ _ _ Shared03.fact888 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact900 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact880 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact901 : ¬(T2Space (sp4)) :=
  propLogic76 _ _ _ Shared03.fact889 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact902 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact877 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact903 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact904 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact885 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact905 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic76 _ _ _ Shared03.fact870 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact906 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic75 _ _ _ Shared03.fact969 Shared03.fact883 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact907 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic74 _ _ _ Shared03.fact950 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact908 : TopologyByExample.CSpace (sp4) :=
  propLogic75 _ _ _ Shared03.fact952 Shared03.fact872 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact909 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic75 _ _ _ Shared03.fact963 Shared03.fact875 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact910 : CompactSpace (sp4) :=
  propLogic75 _ _ _ Shared03.fact995 Shared03.fact874 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact911 : LocallyCompactSpace (sp4) :=
  propLogic75 _ _ _ Shared03.fact953 Shared03.fact881 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact912 : ¬(PrespectralSpace (sp4)) :=
  propLogic74 _ _ _ Shared03.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact913 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact873 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact914 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact915 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic76 _ _ _ Shared03.fact891 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact916 : ¬(Finite (sp4)) :=
  propLogic76 _ _ _ Shared03.fact878 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact917 : ¬(Countable (sp4)) :=
  propLogic76 _ _ _ Shared03.fact876 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact918 : ¬(FirstCountableTopology (sp4)) :=
  propLogic76 _ _ _ Shared03.fact879 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact919 : ¬(SecondCountableTopology (sp4)) :=
  propLogic76 _ _ _ Shared03.fact884 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact920 : BaireSpace (sp4) :=
  propLogic75 _ _ _ Shared03.fact957 Shared03.fact871 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact921 : T0Space (sp4) :=
  propLogic75 _ _ _ Shared03.fact973 Shared03.fact887 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact922 : CompactSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact995 Shared03.fact648 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic76 _ _ _ Shared03.fact656 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact924 : ¬(Finite (sp17)) :=
  propLogic76 _ _ _ Shared03.fact652 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact925 : ¬(Countable (sp17)) :=
  propLogic76 _ _ _ Shared03.fact650 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact926 : ¬(SecondCountableTopology (sp17)) :=
  propLogic76 _ _ _ Shared03.fact658 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact927 : TopologyByExample.TDSpace (sp62) :=
  propLogic44 _ _ _ Shared01.fact432 Shared00.fact273 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact928 : T1Space (sp62) :=
  propLogic44 _ _ _ Shared01.fact435 Shared00.fact263 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact929 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic42 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact930 : ¬(T2Space (sp62)) :=
  propLogic42 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact931 : TopologyByExample.DSpace (sp62) :=
  propLogic44 _ _ _ Shared01.fact423 Shared00.fact264 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact932 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic44 _ _ _ Shared01.fact436 Shared00.fact277 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact933 : TopologyByExample.SoberSpace (sp62) :=
  propLogic44 _ _ _ Shared01.fact431 Shared00.fact272 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact934 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic42 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact935 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic42 _ _ _ fact279 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact936 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic42 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact937 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic42 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact938 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic42 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact939 : ¬(CompactSpace (sp62)) :=
  propLogic46 _ _ _ Shared01.fact417 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact940 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic42 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact941 : ¬(PrespectralSpace (sp62)) :=
  propLogic42 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact942 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic44 _ _ _ Shared01.fact416 Shared00.fact253 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact943 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic42 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact944 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic42 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact945 : ¬(Finite (sp62)) :=
  propLogic42 _ _ _ fact301 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact946 : ¬(Countable (sp62)) :=
  propLogic46 _ _ _ Shared01.fact421 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact947 : ¬(FirstCountableTopology (sp62)) :=
  propLogic42 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact948 : ¬(SecondCountableTopology (sp62)) :=
  propLogic42 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact949 : BaireSpace (sp62) :=
  propLogic44 _ _ _ Shared01.fact410 Shared00.fact251 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact950 : T0Space (sp62) :=
  propLogic44 _ _ _ Shared01.fact434 Shared00.fact275 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact951 : ¬(T1Space (sp20)) :=
  propLogic42 _ _ _ Shared01.fact108 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact952 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact953 : ¬(T2Space (sp20)) :=
  propLogic42 _ _ _ Shared01.fact109 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact954 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic44 _ _ _ fact541 Shared01.fact81 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact956 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic42 _ _ _ Shared01.fact111 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact957 : ¬(Finite (sp20)) :=
  propLogic42 _ _ _ Shared01.fact90 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact958 : TopologyByExample.TDSpace (sp32) :=
  propLogic72 _ _ _ Shared00.fact273 Shared02.fact386 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact959 : ¬(T1Space (sp32)) :=
  propLogic54 _ _ _ Shared03.fact500 («conditional_rule.sum-t1» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact960 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic54 _ _ _ Shared03.fact490 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact961 : ¬(T2Space (sp32)) :=
  propLogic54 _ _ _ Shared03.fact502 («conditional_rule.sum-t2» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact962 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic54 _ _ _ Shared03.fact479 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact963 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic54 _ _ _ Shared03.fact489 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact964 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic54 _ _ _ Shared03.fact496 («conditional_rule.sum-sober» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact965 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic48 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact966 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic54 _ _ _ Shared03.fact481 («conditional_rule.sum-scott» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact967 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic48 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact968 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic48 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact969 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic48 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact970 : CompactSpace (sp32) :=
  propLogic72 _ _ _ Shared00.fact254 Shared03.fact469 («conditional_rule.sum-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact971 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic48 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact972 : ¬(PrespectralSpace (sp32)) :=
  propLogic48 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact973 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic72 _ _ _ Shared00.fact253 Shared01.fact155 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic48 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic54 _ _ _ Shared03.fact510 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact976 : ¬(Finite (sp32)) :=
  propLogic54 _ _ _ Shared03.fact482 («conditional_rule.sum-finite» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact977 : ¬(Countable (sp32)) :=
  propLogic54 _ _ _ Shared03.fact477 («conditional_rule.sum-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact978 : ¬(FirstCountableTopology (sp32)) :=
  propLogic48 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact979 : ¬(SecondCountableTopology (sp32)) :=
  propLogic54 _ _ _ Shared03.fact494 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact980 : BaireSpace (sp32) :=
  propLogic72 _ _ _ Shared00.fact251 Shared03.fact459 («conditional_rule.sum-baire» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact981 : T0Space (sp32) :=
  propLogic72 _ _ _ Shared00.fact275 Shared03.fact488 («conditional_rule.sum-t0» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact982 : TopologyByExample.TDSpace (sp55) :=
  propLogic72 _ _ _ Shared03.fact358 Shared00.fact273 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact983 : T1Space (sp55) :=
  propLogic72 _ _ _ Shared03.fact328 Shared00.fact263 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic48 _ _ _ Shared02.fact486 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact985 : ¬(T2Space (sp55)) :=
  propLogic48 _ _ _ Shared02.fact496 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact986 : TopologyByExample.DSpace (sp55) :=
  propLogic72 _ _ _ Shared03.fact329 Shared00.fact264 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact987 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact988 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact989 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic48 _ _ _ Shared03.fact326 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact990 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact359 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact991 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact333 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact992 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact332 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact993 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic54 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact994 : CompactSpace (sp55) :=
  propLogic72 _ _ _ Shared03.fact575 Shared00.fact254 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact995 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic54 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact996 : ¬(PrespectralSpace (sp55)) :=
  propLogic54 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact997 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic72 _ _ _ Shared03.fact339 Shared00.fact253 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact998 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic54 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact999 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic48 _ _ _ Shared02.fact500 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1000 : ¬(Finite (sp55)) :=
  propLogic48 _ _ _ Shared03.fact352 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1001 : ¬(Countable (sp55)) :=
  propLogic48 _ _ _ Shared03.fact348 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1002 : ¬(FirstCountableTopology (sp55)) :=
  propLogic48 _ _ _ Shared03.fact325 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1003 : ¬(SecondCountableTopology (sp55)) :=
  propLogic48 _ _ _ Shared03.fact351 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1004 : BaireSpace (sp55) :=
  propLogic72 _ _ _ Shared03.fact335 Shared00.fact251 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1005 : T0Space (sp55) :=
  propLogic72 _ _ _ Shared03.fact364 Shared00.fact275 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1006 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic46 _ _ _ Shared02.fact536 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1007 : ¬(T1Space (sp50)) :=
  propLogic46 _ _ _ Shared02.fact539 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic42 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1009 : ¬(T2Space (sp50)) :=
  propLogic42 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1010 : TopologyByExample.DSpace (sp50) :=
  propLogic44 _ _ _ Shared02.fact524 Shared00.fact264 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1011 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic44 _ _ _ Shared02.fact512 Shared00.fact277 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1012 : TopologyByExample.SoberSpace (sp50) :=
  propLogic44 _ _ _ Shared02.fact511 Shared00.fact272 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic42 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1014 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic42 _ _ _ fact279 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic42 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic42 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1017 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic42 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1018 : CompactSpace (sp50) :=
  propLogic44 _ _ _ Shared02.fact517 Shared00.fact254 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1019 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic42 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1020 : ¬(PrespectralSpace (sp50)) :=
  propLogic42 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1021 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic44 _ _ _ Shared01.fact887 Shared00.fact253 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic42 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1023 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic42 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1024 : ¬(Finite (sp50)) :=
  propLogic42 _ _ _ fact301 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1025 : ¬(Countable (sp50)) :=
  propLogic46 _ _ _ Shared01.fact889 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1026 : ¬(FirstCountableTopology (sp50)) :=
  propLogic42 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1027 : ¬(SecondCountableTopology (sp50)) :=
  propLogic42 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1028 : BaireSpace (sp50) :=
  propLogic44 _ _ _ Shared01.fact886 Shared00.fact251 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1029 : T0Space (sp50) :=
  propLogic44 _ _ _ Shared02.fact523 Shared00.fact275 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1030 : TopologyByExample.TDSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact988 Shared00.fact273 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1031 : T1Space (sp57) :=
  propLogic72 _ _ _ Shared03.fact990 Shared00.fact263 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic54 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1033 : ¬(T2Space (sp57)) :=
  propLogic54 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1034 : TopologyByExample.DSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact986 Shared00.fact264 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1035 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact991 Shared00.fact277 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1036 : TopologyByExample.SoberSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact987 Shared00.fact272 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic54 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1038 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic54 _ _ _ fact279 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic54 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic54 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1041 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic54 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1042 : CompactSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact984 Shared00.fact254 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1043 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic54 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1044 : ¬(PrespectralSpace (sp57)) :=
  propLogic54 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1045 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact983 Shared00.fact253 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1046 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic54 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic54 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1048 : ¬(Finite (sp57)) :=
  propLogic54 _ _ _ fact301 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1049 : ¬(Countable (sp57)) :=
  propLogic48 _ _ _ Shared03.fact985 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1050 : ¬(FirstCountableTopology (sp57)) :=
  propLogic54 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1051 : ¬(SecondCountableTopology (sp57)) :=
  propLogic54 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1052 : BaireSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact980 Shared00.fact251 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1053 : T0Space (sp57) :=
  propLogic72 _ _ _ Shared03.fact989 Shared00.fact275 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1054 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic43 _ _ fact607 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1055 : Nonempty (sp20) := by
  have h2215 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h2215
  have h2214 : Nonempty (sp20) := inferInstance
  exact h2214
private theorem fact1056 : ¬(T1Space (sp7)) :=
  have _h2216 : Nonempty (sp20) := condition1055
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact1057 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2219 : Nonempty (sp20) := condition1055
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact1058 : ¬(T2Space (sp7)) :=
  have _h2222 : Nonempty (sp20) := condition1055
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact1059 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic43 _ _ fact612 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact1060 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic43 _ _ fact614 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact1061 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact616 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact1062 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic43 _ _ fact618 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact1063 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic45 _ _ fact620 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact1064 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic43 _ _ fact622 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact1065 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic43 _ _ fact624 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact1066 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic43 _ _ fact626 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact1067 : CompactSpace (sp7) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact1068 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic43 _ _ fact630 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact1069 : ¬(PrespectralSpace (sp7)) :=
  propLogic43 _ _ fact632 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact1070 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic45 _ _ fact954 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact1071 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact955 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact1072 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2251 : Nonempty (sp20) := condition1055
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1073 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact957 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact1074 : ¬(Countable (sp7)) :=
  propLogic43 _ _ fact638 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact1075 : ¬(FirstCountableTopology (sp7)) :=
  propLogic43 _ _ fact640 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact1076 : ¬(SecondCountableTopology (sp7)) :=
  propLogic43 _ _ fact642 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact1077 : BaireSpace (sp7) :=
  propLogic45 _ _ fact645 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact1078 : T0Space (sp7) :=
  propLogic45 _ _ fact647 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact1079 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact991 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1080 : ¬(T1Space (sp6)) :=
  propLogic46 _ _ _ Shared01.fact993 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1081 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact985 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1082 : ¬(T2Space (sp6)) :=
  propLogic46 _ _ _ Shared01.fact995 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1083 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic42 _ _ _ Shared03.fact934 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1084 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic42 _ _ _ Shared03.fact946 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1085 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic42 _ _ _ Shared03.fact941 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1086 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic46 _ _ _ Shared01.fact959 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1087 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic44 _ _ _ Shared01.fact989 Shared03.fact939 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1088 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact962 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1089 : TopologyByExample.CSpace (sp6) :=
  propLogic44 _ _ _ Shared01.fact970 Shared03.fact929 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1090 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared01.fact978 Shared03.fact932 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1091 : ¬(CompactSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact975 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1092 : LocallyCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared01.fact986 Shared03.fact938 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1093 : ¬(PrespectralSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact976 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1094 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic44 _ _ _ Shared01.fact974 Shared03.fact930 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1095 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact987 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1096 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact997 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1097 : ¬(Finite (sp6)) :=
  propLogic46 _ _ _ Shared01.fact980 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1098 : ¬(Countable (sp6)) :=
  propLogic46 _ _ _ Shared01.fact979 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1099 : ¬(FirstCountableTopology (sp6)) :=
  propLogic42 _ _ _ Shared03.fact936 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1100 : ¬(SecondCountableTopology (sp6)) :=
  propLogic46 _ _ _ Shared01.fact990 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1101 : BaireSpace (sp6) :=
  propLogic44 _ _ _ Shared01.fact969 Shared03.fact928 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1102 : T0Space (sp6) :=
  propLogic44 _ _ _ Shared01.fact992 Shared03.fact943 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1103 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic76 _ _ _ Shared03.fact972 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1104 : ¬(T1Space (sp23)) :=
  propLogic76 _ _ _ Shared03.fact975 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1105 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic76 _ _ _ Shared03.fact967 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1106 : ¬(T2Space (sp23)) :=
  propLogic76 _ _ _ Shared03.fact976 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1107 : TopologyByExample.DSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact94 Shared03.fact965 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1108 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact103 Shared03.fact977 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1109 : TopologyByExample.SoberSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact100 Shared03.fact971 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1110 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic76 _ _ _ Shared03.fact948 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1111 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact98 Shared03.fact970 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1112 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic76 _ _ _ Shared03.fact951 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1113 : TopologyByExample.CSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact80 Shared03.fact959 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1114 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact91 Shared03.fact964 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1115 : ¬(CompactSpace (sp23)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1116 : LocallyCompactSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact90 Shared03.fact968 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1117 : ¬(PrespectralSpace (sp23)) :=
  propLogic76 _ _ _ Shared03.fact962 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1118 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact84 Shared03.fact961 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1119 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1120 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic76 _ _ _ Shared03.fact978 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1121 : ¬(Finite (sp23)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1122 : ¬(Countable (sp23)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1123 : ¬(FirstCountableTopology (sp23)) :=
  propLogic76 _ _ _ Shared03.fact966 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1124 : ¬(SecondCountableTopology (sp23)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1125 : BaireSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact79 Shared03.fact958 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1126 : T0Space (sp23) :=
  propLogic75 _ _ _ Shared03.fact101 Shared03.fact974 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1127 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic76 _ _ _ Shared03.fact942 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1128 : ¬(T1Space (sp12)) :=
  propLogic76 _ _ _ Shared03.fact944 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1129 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic76 _ _ _ Shared03.fact937 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1130 : ¬(T2Space (sp12)) :=
  propLogic76 _ _ _ Shared03.fact945 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1131 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic76 _ _ _ Shared03.fact934 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1132 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic76 _ _ _ Shared03.fact946 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1133 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic76 _ _ _ Shared03.fact941 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1134 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic76 _ _ _ Shared03.fact927 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1135 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact969 Shared03.fact939 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1136 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic74 _ _ _ Shared03.fact950 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1137 : TopologyByExample.CSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact952 Shared03.fact929 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1138 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact963 Shared03.fact932 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1139 : CompactSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact995 Shared03.fact931 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1140 : LocallyCompactSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact953 Shared03.fact938 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1141 : ¬(PrespectralSpace (sp12)) :=
  propLogic74 _ _ _ Shared03.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1142 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact960 Shared03.fact930 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1143 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic74 _ _ _ Shared03.fact1001 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1144 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic76 _ _ _ Shared03.fact947 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1145 : ¬(Finite (sp12)) :=
  propLogic76 _ _ _ Shared03.fact935 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1146 : ¬(Countable (sp12)) :=
  propLogic76 _ _ _ Shared03.fact933 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1147 : ¬(FirstCountableTopology (sp12)) :=
  propLogic76 _ _ _ Shared03.fact936 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1148 : ¬(SecondCountableTopology (sp12)) :=
  propLogic76 _ _ _ Shared03.fact940 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1149 : BaireSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact957 Shared03.fact928 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1150 : T0Space (sp12) :=
  propLogic75 _ _ _ Shared03.fact973 Shared03.fact943 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1151 : TopologyByExample.TDSpace (sp11) :=
  propLogic44 _ _ _ Shared00.fact273 Shared00.fact458 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1152 : ¬(T1Space (sp11)) :=
  propLogic42 _ _ _ Shared00.fact460 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1153 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1154 : ¬(T2Space (sp11)) :=
  propLogic46 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1155 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic42 _ _ _ Shared00.fact449 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1156 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic42 _ _ _ Shared00.fact462 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1157 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic42 _ _ _ Shared00.fact455 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic46 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1159 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic46 _ _ _ fact279 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1160 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic46 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1161 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic46 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1162 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic46 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1163 : CompactSpace (sp11) :=
  propLogic44 _ _ _ Shared00.fact254 Shared00.fact446 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1164 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic46 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1165 : ¬(PrespectralSpace (sp11)) :=
  propLogic46 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1166 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic42 _ _ _ Shared00.fact444 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1167 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic46 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1168 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1169 : ¬(Finite (sp11)) :=
  propLogic46 _ _ _ fact301 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1170 : Countable (sp11) :=
  propLogic44 _ _ _ Shared00.fact262 Shared00.fact448 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1171 : ¬(FirstCountableTopology (sp11)) :=
  propLogic46 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1172 : ¬(SecondCountableTopology (sp11)) :=
  propLogic46 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1173 : BaireSpace (sp11) :=
  propLogic44 _ _ _ Shared00.fact251 Shared00.fact442 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1174 : T0Space (sp11) :=
  propLogic44 _ _ _ Shared00.fact275 Shared00.fact459 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1175 : TopologyByExample.TDSpace (sp21) :=
  propLogic45 _ _ fact187 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1176 : Nonempty (sp39) := by
  have h2461 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h2461
  have h2460 : Nonempty (sp39) := inferInstance
  exact h2460
private theorem fact1177 : ¬(T1Space (sp21)) :=
  have _h2462 : Nonempty (sp39) := condition1176
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1178 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2465 : Nonempty (sp39) := condition1176
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1179 : ¬(T2Space (sp21)) :=
  have _h2468 : Nonempty (sp39) := condition1176
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1180 : TopologyByExample.DSpace (sp21) :=
  propLogic45 _ _ fact191 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1181 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic43 _ _ fact192 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1182 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact193 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1183 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic81 _ _ fact194 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1184 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic97 _ _ _ fact195 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1185 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact196 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1186 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact197 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1187 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic43 _ _ fact198 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1188 : CompactSpace (sp21) :=
  propLogic45 _ _ fact199 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1189 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic43 _ _ fact200 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1190 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact201 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1191 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic43 _ _ fact202 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1192 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact203 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1193 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2497 : Nonempty (sp39) := condition1176
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1194 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact205 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1195 : Countable (sp21) :=
  propLogic45 _ _ fact206 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1196 : ¬(FirstCountableTopology (sp21)) :=
  propLogic43 _ _ fact207 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1197 : ¬(SecondCountableTopology (sp21)) :=
  propLogic43 _ _ fact208 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1198 : BaireSpace (sp21) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1199 : T0Space (sp21) :=
  propLogic45 _ _ fact210 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1200 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic74 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1201 : ¬(T1Space (sp16)) :=
  propLogic74 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1202 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic74 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1203 : ¬(T2Space (sp16)) :=
  propLogic74 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1204 : TopologyByExample.DSpace (sp16) :=
  propLogic75 _ _ _ Shared03.fact460 fact680 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1205 : TopologyByExample.SoberSpace (sp37) :=
  propLogic49 _ _ _ Shared00.fact272 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1206 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic2 _ _ fact1205 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp37)))
private theorem fact1207 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic75 _ _ _ Shared03.fact462 fact1206 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1208 : TopologyByExample.SoberSpace (sp16) :=
  propLogic75 _ _ _ Shared03.fact461 fact1205 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1209 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic74 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1210 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h2533 : Nonempty (sp65) := condition675
  have _h2534 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic53 _ _ _ _ _ fact279 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1211 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic76 _ _ _ fact1210 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1212 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h2539 : Nonempty (sp65) := condition675
  have _h2540 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ fact282 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic76 _ _ _ fact1212 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1214 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h2545 : Nonempty (sp65) := condition675
  have _h2546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ fact281 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic76 _ _ _ fact1214 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1216 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic76 _ _ _ fact688 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1217 : CompactSpace (sp16) :=
  propLogic75 _ _ _ Shared03.fact435 fact690 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1218 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic76 _ _ _ fact692 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1219 : ¬(PrespectralSpace (sp16)) :=
  propLogic76 _ _ _ fact694 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1220 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic76 _ _ _ fact696 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic76 _ _ _ fact698 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic74 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1223 : ¬(Finite (sp16)) :=
  propLogic74 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1224 : Countable (sp37) :=
  propLogic49 _ _ _ Shared00.fact262 Shared02.fact162 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1225 : Countable (sp16) :=
  propLogic75 _ _ _ Shared03.fact444 fact1224 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1226 : ¬(FirstCountableTopology (sp37)) :=
  have _h2571 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic32 _ _ Shared00.fact268 («conditional_rule.product-first-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1227 : ¬(FirstCountableTopology (sp16)) :=
  propLogic76 _ _ _ fact1226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1228 : ¬(SecondCountableTopology (sp37)) :=
  have _h2576 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic32 _ _ Shared00.fact271 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1229 : ¬(SecondCountableTopology (sp16)) :=
  propLogic76 _ _ _ fact1228 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1230 : BaireSpace (sp16) :=
  propLogic75 _ _ _ Shared01.fact295 fact705 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1231 : T0Space (sp16) :=
  propLogic75 _ _ _ Shared03.fact451 fact707 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1232 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2584 : Nonempty (sp65) := condition675
  have _h2585 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic57 _ _ _ Shared02.fact166 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1233 : ¬(T2Space (sp37)) :=
  have _h2588 : Nonempty (sp65) := condition675
  have _h2589 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact173 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1234 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h2592 : Nonempty (sp65) := condition675
  have _h2593 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic48 _ _ _ fact277 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1235 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h2596 : Nonempty (sp65) := condition675
  have _h2597 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact176 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1236 : ¬(Finite (sp37)) :=
  have _h2600 : Nonempty (sp65) := condition675
  have _h2601 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition222
  propLogic54 _ _ _ Shared02.fact164 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1237 : TopologyByExample.TDSpace (sp48) :=
  propLogic72 _ _ _ Shared00.fact273 Shared03.fact707 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1238 : T1Space (sp48) :=
  propLogic72 _ _ _ Shared00.fact263 Shared03.fact706 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1239 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic48 _ _ _ Shared00.fact269 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1240 : ¬(T2Space (sp48)) :=
  propLogic48 _ _ _ Shared00.fact276 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1241 : TopologyByExample.DSpace (sp48) :=
  propLogic72 _ _ _ Shared00.fact264 Shared03.fact728 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1242 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic72 _ _ _ Shared00.fact277 Shared02.fact1081 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1243 : TopologyByExample.SoberSpace (sp48) :=
  propLogic72 _ _ _ Shared00.fact272 Shared03.fact736 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1244 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic48 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1245 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic48 _ _ _ fact279 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1246 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic48 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1247 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic48 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1248 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic48 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1249 : CompactSpace (sp48) :=
  propLogic72 _ _ _ Shared00.fact254 Shared02.fact1074 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1250 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic48 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1251 : ¬(PrespectralSpace (sp48)) :=
  propLogic48 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1252 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic54 _ _ _ Shared03.fact718 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic48 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1254 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic48 _ _ _ Shared00.fact278 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1255 : ¬(Finite (sp48)) :=
  propLogic48 _ _ _ fact301 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1256 : Countable (sp48) :=
  propLogic72 _ _ _ Shared00.fact262 Shared03.fact726 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1257 : ¬(FirstCountableTopology (sp48)) :=
  propLogic48 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1258 : ¬(SecondCountableTopology (sp48)) :=
  propLogic48 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1259 : BaireSpace (sp48) :=
  propLogic72 _ _ _ Shared00.fact251 Shared03.fact715 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1260 : T0Space (sp48) :=
  propLogic72 _ _ _ Shared00.fact275 Shared03.fact739 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1261 : TopologyByExample.TDSpace (sp47) :=
  propLogic72 _ _ _ Shared00.fact273 Shared03.fact255 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : ¬(T1Space (sp47)) :=
  propLogic54 _ _ _ Shared03.fact256 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact249 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(T2Space (sp47)) :=
  propLogic54 _ _ _ Shared03.fact257 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact246 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact253 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact254 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic48 _ _ _ fact277 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic48 _ _ _ fact279 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic48 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic48 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic48 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : CompactSpace (sp47) :=
  propLogic72 _ _ _ Shared00.fact254 Shared03.fact241 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic48 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : ¬(PrespectralSpace (sp47)) :=
  propLogic48 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic72 _ _ _ Shared00.fact253 Shared03.fact240 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic48 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1278 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact259 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : ¬(Finite (sp47)) :=
  propLogic54 _ _ _ Shared03.fact247 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1280 : Countable (sp47) :=
  propLogic72 _ _ _ Shared00.fact262 Shared03.fact245 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1281 : ¬(FirstCountableTopology (sp47)) :=
  propLogic48 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1282 : ¬(SecondCountableTopology (sp47)) :=
  propLogic48 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1283 : BaireSpace (sp47) :=
  propLogic72 _ _ _ Shared00.fact251 Shared03.fact237 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1284 : T0Space (sp47) :=
  propLogic72 _ _ _ Shared00.fact275 Shared03.fact252 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1285 : TopologyByExample.TDSpace (sp51) :=
  propLogic45 _ _ fact332 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1286 : ¬(T1Space (sp51)) :=
  have _h2702 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2705 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1288 : ¬(T2Space (sp51)) :=
  have _h2708 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1289 : TopologyByExample.DSpace (sp51) :=
  propLogic45 _ _ fact338 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1290 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic43 _ _ fact340 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1291 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic43 _ _ fact342 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic81 _ _ fact344 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic97 _ _ _ fact346 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic43 _ _ fact348 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic43 _ _ fact350 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic43 _ _ fact352 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1297 : CompactSpace (sp51) :=
  propLogic45 _ _ fact379 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic43 _ _ fact355 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1299 : ¬(PrespectralSpace (sp51)) :=
  propLogic43 _ _ fact357 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1300 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic45 _ _ fact359 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic43 _ _ fact361 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2737 : Nonempty (sp66) := condition334
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1303 : ¬(Finite (sp51)) :=
  propLogic43 _ _ fact364 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1304 : Countable (sp51) :=
  propLogic45 _ _ fact366 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1305 : ¬(FirstCountableTopology (sp51)) :=
  propLogic43 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1306 : ¬(SecondCountableTopology (sp51)) :=
  propLogic43 _ _ fact370 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1307 : BaireSpace (sp51) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1308 : T0Space (sp51) :=
  propLogic45 _ _ fact374 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1309 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1310 : ¬(T1Space (sp49)) :=
  propLogic46 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1312 : ¬(T2Space (sp49)) :=
  propLogic46 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1313 : TopologyByExample.DSpace (sp49) :=
  propLogic44 _ _ _ Shared03.fact460 Shared00.fact264 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1314 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic44 _ _ _ Shared03.fact462 Shared00.fact277 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1315 : TopologyByExample.SoberSpace (sp49) :=
  propLogic44 _ _ _ Shared03.fact461 Shared00.fact272 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic46 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1317 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic42 _ _ _ fact279 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1318 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic42 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1319 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic42 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1320 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic42 _ _ _ fact287 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1321 : CompactSpace (sp49) :=
  propLogic44 _ _ _ Shared03.fact435 Shared00.fact254 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1322 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic42 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1323 : ¬(PrespectralSpace (sp49)) :=
  propLogic42 _ _ _ fact291 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1324 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic44 _ _ _ Shared02.fact883 Shared00.fact253 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic42 _ _ _ fact296 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1326 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1327 : ¬(Finite (sp49)) :=
  propLogic46 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1328 : Countable (sp49) :=
  propLogic44 _ _ _ Shared03.fact444 Shared00.fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1329 : ¬(FirstCountableTopology (sp49)) :=
  propLogic42 _ _ _ Shared00.fact268 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1330 : ¬(SecondCountableTopology (sp49)) :=
  propLogic42 _ _ _ Shared00.fact271 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1331 : BaireSpace (sp49) :=
  propLogic44 _ _ _ Shared01.fact295 Shared00.fact251 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1332 : T0Space (sp49) :=
  propLogic44 _ _ _ Shared03.fact451 Shared00.fact275 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic42 _ _ _ Shared02.fact710 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1334 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic76 _ _ _ fact1333 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1335 : ¬(T1Space (sp14)) :=
  propLogic46 _ _ _ fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1336 : ¬(T1Space (sp3)) :=
  propLogic76 _ _ _ fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1337 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
private theorem fact1338 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic11 _ _ _ fact478 fact1337 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic46 _ _ _ fact1338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic76 _ _ _ fact1339 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1341 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact509 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1342 : ¬(T2Space (sp14)) :=
  propLogic46 _ _ _ fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1343 : ¬(T2Space (sp3)) :=
  propLogic76 _ _ _ fact1342 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1344 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic46 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1345 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic76 _ _ _ fact1344 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1346 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic15 _ _ _ fact499 fact457 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1347 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic46 _ _ _ fact1346 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1348 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic76 _ _ _ fact1347 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1349 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic0 _ _ fact1346 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1350 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic46 _ _ _ fact1349 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1351 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic76 _ _ _ fact1350 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1352 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic42 _ _ _ Shared02.fact686 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1353 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic76 _ _ _ fact1352 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1354 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic44 _ _ _ fact526 Shared02.fact708 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1355 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact768 fact1354 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1356 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic42 _ _ _ Shared02.fact689 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1357 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic76 _ _ _ fact1356 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1358 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic74 _ _ _ Shared03.fact746 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1359 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic44 _ _ _ fact475 Shared02.fact702 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1360 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact756 fact1359 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1361 : CompactSpace (sp14) :=
  propLogic44 _ _ _ fact479 Shared02.fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1362 : CompactSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact902 fact1361 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1363 : LocallyCompactSpace (sp14) :=
  propLogic44 _ _ _ fact474 Shared02.fact706 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1364 : LocallyCompactSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact755 fact1363 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1365 : ¬(PrespectralSpace (sp14)) :=
  propLogic42 _ _ _ Shared02.fact700 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1366 : ¬(PrespectralSpace (sp3)) :=
  propLogic76 _ _ _ fact1365 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1367 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic42 _ _ _ Shared02.fact697 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1368 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic76 _ _ _ fact1367 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1369 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic42 _ _ _ Shared02.fact707 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1370 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic76 _ _ _ fact1369 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1371 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact1341 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1372 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic5 _ _ _ fact499 fact1371 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1373 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic46 _ _ _ fact1372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1374 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic76 _ _ _ fact1373 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1375 : ¬(Finite (sp14)) :=
  propLogic46 _ _ _ fact1337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1376 : ¬(Finite (sp3)) :=
  propLogic76 _ _ _ fact1375 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1377 : ¬(Countable (sp14)) :=
  propLogic46 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1378 : ¬(Countable (sp3)) :=
  propLogic76 _ _ _ fact1377 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1379 : FirstCountableTopology (sp14) :=
  propLogic44 _ _ _ fact496 Shared02.fact705 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1380 : FirstCountableTopology (sp3) :=
  propLogic75 _ _ _ Shared03.fact761 fact1379 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1381 : ¬(SecondCountableTopology (sp14)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1382 : ¬(SecondCountableTopology (sp3)) :=
  propLogic76 _ _ _ fact1381 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1383 : BaireSpace (sp14) :=
  propLogic44 _ _ _ fact644 Shared02.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1384 : BaireSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact749 fact1383 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1385 : T0Space (sp14) :=
  propLogic44 _ _ _ fact499 Shared02.fact711 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1386 : T0Space (sp3) :=
  propLogic75 _ _ _ Shared03.fact742 fact1385 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp14)))
private theorem fact1387 : TopologyByExample.CSpace (sp14) :=
  propLogic44 _ _ _ fact573 Shared02.fact696 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1388 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic42 _ _ _ fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1389 : ¬(T1Space (sp15)) :=
  propLogic46 _ _ _ Shared02.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic46 _ _ _ Shared02.fact615 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1391 : ¬(T2Space (sp15)) :=
  propLogic46 _ _ _ Shared02.fact636 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1392 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic42 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1393 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic42 _ _ _ fact1392 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1394 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic42 _ _ _ fact1346 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1395 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic42 _ _ _ fact1394 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1396 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic42 _ _ _ fact1349 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic42 _ _ _ fact1396 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic42 _ _ _ fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1399 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic44 _ _ _ Shared01.fact459 fact527 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic42 _ _ _ fact529 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic42 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1402 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic44 _ _ _ Shared03.fact612 fact533 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1403 : CompactSpace (sp15) :=
  propLogic44 _ _ _ Shared03.fact607 fact535 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1404 : LocallyCompactSpace (sp15) :=
  propLogic44 _ _ _ Shared03.fact611 fact537 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1405 : PrespectralSpace (sp15) :=
  propLogic44 _ _ _ Shared03.fact609 fact539 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1406 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic46 _ _ _ Shared03.fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic46 _ _ _ Shared03.fact625 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic46 _ _ _ Shared02.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1409 : ¬(Finite (sp15)) :=
  propLogic46 _ _ _ Shared01.fact451 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1410 : ¬(Countable (sp15)) :=
  propLogic42 _ _ _ fact548 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1411 : FirstCountableTopology (sp15) :=
  propLogic44 _ _ _ Shared03.fact620 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1412 : ¬(SecondCountableTopology (sp15)) :=
  propLogic42 _ _ _ fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1413 : BaireSpace (sp34) :=
  propLogic44 _ _ _ Shared03.fact749 fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1414 : BaireSpace (sp15) :=
  propLogic44 _ _ _ Shared03.fact601 fact1413 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1415 : T0Space (sp15) :=
  propLogic44 _ _ _ Shared03.fact633 fact555 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1416 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic42 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : ¬(T1Space (sp19)) :=
  propLogic46 _ _ _ fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1418 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic46 _ _ _ fact1338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1419 : ¬(T2Space (sp19)) :=
  propLogic46 _ _ _ fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1420 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic46 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic46 _ _ _ fact1346 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1422 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic46 _ _ _ fact1349 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic42 _ _ _ Shared03.fact596 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1424 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic44 _ _ _ fact526 Shared03.fact627 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1425 : TopologyByExample.BSpace (sp19) :=
  propLogic44 _ _ _ fact570 Shared03.fact599 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1426 : TopologyByExample.CSpace (sp19) :=
  propLogic44 _ _ _ fact573 Shared03.fact604 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic44 _ _ _ fact475 Shared03.fact613 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : CompactSpace (sp19) :=
  propLogic44 _ _ _ fact479 Shared03.fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : LocallyCompactSpace (sp19) :=
  propLogic44 _ _ _ fact474 Shared03.fact624 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1430 : PrespectralSpace (sp19) :=
  propLogic44 _ _ _ fact484 Shared03.fact610 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1431 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic42 _ _ _ Shared03.fact606 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1432 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic42 _ _ _ Shared03.fact626 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1433 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic46 _ _ _ fact1372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1434 : ¬(Finite (sp19)) :=
  propLogic46 _ _ _ fact1337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1435 : ¬(Countable (sp19)) :=
  propLogic46 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1436 : FirstCountableTopology (sp19) :=
  propLogic44 _ _ _ fact496 Shared03.fact621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1437 : ¬(SecondCountableTopology (sp19)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1438 : BaireSpace (sp19) :=
  propLogic44 _ _ _ fact644 Shared03.fact602 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1439 : T0Space (sp19) :=
  propLogic44 _ _ _ fact499 Shared03.fact634 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1440 : TopologyByExample.TDSpace (sp44) :=
  propLogic44 _ _ _ Shared01.fact463 fact507 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1441 : ¬(T1Space (sp44)) :=
  propLogic42 _ _ _ fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic42 _ _ _ fact1338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1443 : ¬(T2Space (sp44)) :=
  propLogic42 _ _ _ fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1444 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic42 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic42 _ _ _ fact1346 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1446 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic42 _ _ _ fact1349 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1447 : AlexandrovDiscrete (sp44) :=
  propLogic44 _ _ _ Shared03.fact597 fact473 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1448 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic44 _ _ _ Shared01.fact459 fact526 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1449 : TopologyByExample.BSpace (sp44) :=
  propLogic44 _ _ _ Shared03.fact598 fact570 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1450 : TopologyByExample.CSpace (sp44) :=
  propLogic44 _ _ _ Shared03.fact603 fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1451 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic44 _ _ _ Shared03.fact612 fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1452 : CompactSpace (sp44) :=
  propLogic44 _ _ _ Shared03.fact607 fact479 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1453 : LocallyCompactSpace (sp44) :=
  propLogic44 _ _ _ Shared03.fact611 fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1454 : PrespectralSpace (sp44) :=
  propLogic44 _ _ _ Shared03.fact609 fact484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1455 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic46 _ _ _ Shared03.fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1456 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic46 _ _ _ Shared03.fact625 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1457 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic42 _ _ _ fact1372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1458 : ¬(Finite (sp44)) :=
  propLogic42 _ _ _ fact1337 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1459 : ¬(Countable (sp44)) :=
  propLogic42 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1460 : FirstCountableTopology (sp44) :=
  propLogic44 _ _ _ Shared03.fact620 fact496 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1461 : ¬(SecondCountableTopology (sp44)) :=
  propLogic42 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1462 : BaireSpace (sp44) :=
  propLogic44 _ _ _ Shared03.fact601 fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1463 : T0Space (sp44) :=
  propLogic44 _ _ _ Shared03.fact633 fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1464 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic76 _ _ _ fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1465 : ¬(T1Space (sp34)) :=
  propLogic42 _ _ _ fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1466 : ¬(T1Space (sp9)) :=
  propLogic76 _ _ _ fact1465 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic42 _ _ _ fact1338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic76 _ _ _ fact1467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1469 : ¬(T2Space (sp34)) :=
  propLogic42 _ _ _ fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1470 : ¬(T2Space (sp9)) :=
  propLogic76 _ _ _ fact1469 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1471 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic76 _ _ _ fact1392 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1472 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic76 _ _ _ fact1394 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1473 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic76 _ _ _ fact1396 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1474 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic76 _ _ _ fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1475 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic75 _ _ _ Shared03.fact969 fact527 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1476 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic76 _ _ _ fact529 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1477 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic76 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1478 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic75 _ _ _ Shared03.fact963 fact533 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1479 : CompactSpace (sp9) :=
  propLogic75 _ _ _ Shared03.fact995 fact535 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1480 : LocallyCompactSpace (sp9) :=
  propLogic75 _ _ _ Shared03.fact953 fact537 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1481 : ¬(PrespectralSpace (sp9)) :=
  propLogic74 _ _ _ Shared03.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1482 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic75 _ _ _ Shared03.fact960 fact542 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1483 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic74 _ _ _ Shared03.fact1001 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1484 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic42 _ _ _ fact1372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic76 _ _ _ fact1484 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1486 : ¬(Finite (sp34)) :=
  propLogic42 _ _ _ fact1337 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1487 : ¬(Finite (sp9)) :=
  propLogic76 _ _ _ fact1486 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1488 : ¬(Countable (sp9)) :=
  propLogic76 _ _ _ fact548 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1489 : FirstCountableTopology (sp9) :=
  propLogic75 _ _ _ Shared03.fact996 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1490 : ¬(SecondCountableTopology (sp9)) :=
  propLogic76 _ _ _ fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1491 : BaireSpace (sp9) :=
  propLogic75 _ _ _ Shared03.fact957 fact1413 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1492 : T0Space (sp9) :=
  propLogic75 _ _ _ Shared03.fact973 fact555 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1493 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic46 _ _ _ Shared03.fact997 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1494 : ¬(T1Space (sp35)) :=
  propLogic42 _ _ _ fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1495 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic42 _ _ _ fact1338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1496 : ¬(T2Space (sp35)) :=
  propLogic42 _ _ _ fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1497 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic42 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1498 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic42 _ _ _ fact1346 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1499 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic42 _ _ _ fact1349 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1500 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic46 _ _ _ Shared03.fact994 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1501 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic44 _ _ _ Shared03.fact969 fact526 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1502 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic46 _ _ _ Shared03.fact950 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1503 : TopologyByExample.CSpace (sp35) :=
  propLogic44 _ _ _ Shared03.fact952 fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1504 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic44 _ _ _ Shared03.fact963 fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1505 : CompactSpace (sp35) :=
  propLogic44 _ _ _ Shared03.fact995 fact479 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1506 : LocallyCompactSpace (sp35) :=
  propLogic44 _ _ _ Shared03.fact953 fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1507 : ¬(PrespectralSpace (sp35)) :=
  propLogic46 _ _ _ Shared03.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1508 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic44 _ _ _ Shared03.fact960 fact541 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1509 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic46 _ _ _ Shared03.fact1001 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic42 _ _ _ fact1372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1511 : ¬(Finite (sp35)) :=
  propLogic42 _ _ _ fact1337 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1512 : ¬(Countable (sp35)) :=
  propLogic42 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1513 : FirstCountableTopology (sp35) :=
  propLogic44 _ _ _ Shared03.fact996 fact496 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1514 : ¬(SecondCountableTopology (sp35)) :=
  propLogic42 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1515 : BaireSpace (sp35) :=
  propLogic44 _ _ _ Shared03.fact957 fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1516 : T0Space (sp35) :=
  propLogic44 _ _ _ Shared03.fact973 fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1517 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact387 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1518 : ¬(T1Space (sp38)) :=
  propLogic42 _ _ _ fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1519 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic42 _ _ _ fact1338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1520 : ¬(T2Space (sp38)) :=
  propLogic42 _ _ _ fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1521 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic42 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1522 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic42 _ _ _ fact1346 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1523 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic42 _ _ _ fact1349 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1524 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic46 _ _ _ Shared03.fact373 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1525 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact392 fact526 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1526 : TopologyByExample.BSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact374 fact570 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1527 : TopologyByExample.CSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact375 fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1528 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact384 fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1529 : CompactSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact382 fact479 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1530 : LocallyCompactSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact376 fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1531 : PrespectralSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact383 fact484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1532 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact381 fact541 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1533 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1534 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic42 _ _ _ fact1372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1535 : ¬(Finite (sp38)) :=
  propLogic42 _ _ _ fact1337 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1536 : ¬(Countable (sp38)) :=
  propLogic42 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1537 : FirstCountableTopology (sp38) :=
  propLogic44 _ _ _ Shared03.fact386 fact496 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1538 : ¬(SecondCountableTopology (sp38)) :=
  propLogic42 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1539 : BaireSpace (sp38) :=
  propLogic44 _ _ _ Shared03.fact380 fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1540 : T0Space (sp38) :=
  propLogic44 _ _ _ Shared03.fact370 fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1541 : TopologyByExample.TDSpace (sp29) :=
  propLogic45 _ _ fact508 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1542 : Nonempty (sp52) := by
  have h3217 : Nonempty (CofiniteTopology ℕ) := condition458
  let : Nonempty (CofiniteTopology ℕ) := h3217
  have h3218 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition459
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h3218
  have h3216 : Nonempty (sp52) := inferInstance
  exact h3216
private theorem fact1543 : ¬(T1Space (sp29)) :=
  have _h3219 : Nonempty (sp52) := condition1542
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1544 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3222 : Nonempty (sp52) := condition1542
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1545 : ¬(T2Space (sp29)) :=
  have _h3225 : Nonempty (sp52) := condition1542
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1546 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic43 _ _ fact460 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1547 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic43 _ _ fact462 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1548 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic43 _ _ fact464 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1549 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic81 _ _ fact513 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1550 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic97 _ _ _ fact467 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1551 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ fact469 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1552 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ fact471 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1553 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic45 _ _ fact476 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1554 : CompactSpace (sp29) :=
  propLogic45 _ _ fact480 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1555 : LocallyCompactSpace (sp29) :=
  propLogic45 _ _ fact482 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1556 : PrespectralSpace (sp29) :=
  propLogic45 _ _ fact485 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1557 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic45 _ _ fact488 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1558 : TopologicalSpace.NoetherianSpace (sp29) :=
  propLogic45 _ _ fact487 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1559 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3254 : Nonempty (sp52) := condition1542
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1560 : ¬(Finite (sp29)) :=
  propLogic43 _ _ fact515 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1561 : ¬(Countable (sp29)) :=
  propLogic43 _ _ fact494 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1562 : FirstCountableTopology (sp29) :=
  propLogic45 _ _ fact497 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1563 : ¬(SecondCountableTopology (sp29)) :=
  propLogic43 _ _ fact501 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1564 : BaireSpace (sp29) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1565 : T0Space (sp29) :=
  propLogic45 _ _ fact505 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1566 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic48 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1567 : ¬(T1Space (sp41)) :=
  propLogic48 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1568 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic48 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1569 : ¬(T2Space (sp41)) :=
  propLogic48 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1570 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic54 _ _ _ fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1571 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic54 _ _ _ fact1346 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1572 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic54 _ _ _ fact1349 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1573 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic48 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1574 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic72 _ _ _ Shared02.fact903 fact526 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1575 : TopologyByExample.BSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact437 fact570 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1576 : TopologyByExample.CSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact440 fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1577 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact442 fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1578 : CompactSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact435 fact479 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1579 : LocallyCompactSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact441 fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1580 : PrespectralSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact438 fact484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1581 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic72 _ _ _ Shared02.fact883 fact541 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1582 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact432 fact478 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1583 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic48 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1584 : ¬(Finite (sp41)) :=
  propLogic48 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1585 : ¬(Countable (sp41)) :=
  propLogic54 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1586 : FirstCountableTopology (sp41) :=
  propLogic72 _ _ _ Shared03.fact486 fact496 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1587 : ¬(SecondCountableTopology (sp41)) :=
  propLogic54 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1588 : BaireSpace (sp41) :=
  propLogic72 _ _ _ Shared01.fact295 fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1589 : T0Space (sp41) :=
  propLogic72 _ _ _ Shared03.fact451 fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1590 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic54 _ _ _ Shared01.fact143 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1591 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic48 _ _ _ fact1590 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1592 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic54 _ _ _ Shared00.fact817 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1593 : ¬(T1Space (sp27)) :=
  propLogic48 _ _ _ fact1592 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1594 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1595 : ¬(T2Space (sp27)) :=
  propLogic54 _ _ _ Shared03.fact421 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1596 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic54 _ _ _ Shared01.fact125 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1597 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic48 _ _ _ fact1596 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact314 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact315 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic54 _ _ _ Shared03.fact285 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1604 : RegularSpace (OnePoint ℕ) :=
  propLogic101 _ _ _ _ Shared03.fact51 Shared03.fact72 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact1605 : CompactSpace (OnePoint ℕ) :=
  propLogic28 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1606 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact1605 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1607 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic49 _ _ _ fact1604 fact1606 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1608 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1607 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint ℕ)))
private theorem fact1609 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1608 Shared03.fact59 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1610 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact1609 Shared01.fact121 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1611 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic72 _ _ _ fact1610 Shared03.fact299 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1612 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic122 _ _ _ Shared03.fact55 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1613 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic48 _ _ _ fact1612 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1614 : ¬(CompactSpace (sp27)) :=
  propLogic48 _ _ _ fact1613 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1615 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1607 Shared03.fact57 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1616 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact1615 Shared01.fact120 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1617 : LocallyCompactSpace (sp27) :=
  propLogic72 _ _ _ fact1616 Shared03.fact298 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1618 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic54 _ _ _ Shared01.fact112 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1619 : ¬(PrespectralSpace (sp27)) :=
  propLogic48 _ _ _ fact1618 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1620 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic27 _ _ _ _ _ _ _ _ _ _ Shared03.fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1621 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1620 Shared03.fact53 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1622 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact1621 Shared00.fact799 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1623 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic72 _ _ _ fact1622 Shared03.fact294 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1624 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic122 _ _ _ Shared03.fact67 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1625 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic48 _ _ _ fact1624 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic48 _ _ _ fact1625 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1627 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1628 : ¬(Finite (sp27)) :=
  propLogic54 _ _ _ Shared03.fact304 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1629 : Countable (OnePoint ℕ) :=
  propLogic31 _ _ Shared03.fact60 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact1630 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1629 Shared03.fact60 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1631 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact1630 Shared01.fact123 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1632 : Countable (sp27) :=
  propLogic72 _ _ _ fact1631 Shared03.fact419 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1633 : ¬(FirstCountableTopology (sp27)) :=
  propLogic54 _ _ _ Shared03.fact284 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1634 : ¬(SecondCountableTopology (sp27)) :=
  propLogic54 _ _ _ Shared03.fact312 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1635 : ¬(BaireSpace (sp27)) :=
  propLogic54 _ _ _ Shared03.fact290 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1636 : T0Space (OnePoint ℕ) :=
  propLogic31 _ _ Shared03.fact70 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact1637 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1636 Shared03.fact70 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1638 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact1637 Shared01.fact127 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1639 : T0Space (sp27) :=
  propLogic72 _ _ _ fact1638 Shared03.fact319 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1640 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic48 _ _ _ fact1590 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1641 : ¬(T1Space (sp46)) :=
  propLogic48 _ _ _ fact1592 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1642 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic54 _ _ _ Shared02.fact448 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1643 : ¬(T2Space (sp46)) :=
  propLogic54 _ _ _ Shared02.fact458 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1644 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic48 _ _ _ fact1596 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1645 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic54 _ _ _ Shared03.fact556 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1646 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic54 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1647 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic54 _ _ _ Shared03.fact783 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic54 _ _ _ Shared03.fact825 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1649 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic54 _ _ _ Shared03.fact786 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1650 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic54 _ _ _ Shared03.fact785 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1651 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic72 _ _ _ fact1610 Shared03.fact535 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1652 : ¬(CompactSpace (sp46)) :=
  propLogic48 _ _ _ fact1613 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1653 : LocallyCompactSpace (sp46) :=
  propLogic72 _ _ _ fact1616 Shared03.fact534 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1654 : ¬(PrespectralSpace (sp46)) :=
  propLogic48 _ _ _ fact1618 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1655 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic72 _ _ _ fact1622 Shared03.fact793 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1656 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic48 _ _ _ fact1625 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1657 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic54 _ _ _ Shared02.fact462 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1658 : ¬(Finite (sp46)) :=
  propLogic54 _ _ _ Shared03.fact818 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1659 : Countable (sp46) :=
  propLogic72 _ _ _ fact1631 Shared03.fact520 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1660 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3461 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3460 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic103 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact60 Shared03.fact44 h3461
    exact h3460
private theorem fact1661 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic31 _ _ Shared03.fact62 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1662 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3464 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3459 : FirstCountableTopology (OnePoint ℕ) := propLogic7 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1660 fact1661 h3464
    exact h3459
private theorem fact1663 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1662 Shared03.fact66 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1664 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact1663 Shared01.fact132 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1665 : FirstCountableTopology (sp46) :=
  propLogic72 _ _ _ fact1664 Shared03.fact544 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1666 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic104 _ _ _ _ _ _ _ _ Shared03.fact44 Shared03.fact60 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1667 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2 _ _ fact1666 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1668 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1667 Shared03.fact65 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1669 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact1668 Shared01.fact131 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1670 : SecondCountableTopology (sp46) :=
  propLogic72 _ _ _ fact1669 Shared03.fact543 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1671 : ¬(BaireSpace (sp46)) :=
  propLogic54 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1672 : T0Space (sp46) :=
  propLogic72 _ _ _ fact1638 Shared03.fact561 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1673 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact144 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1674 : ¬(T1Space (sp33)) :=
  propLogic46 _ _ _ Shared01.fact146 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1675 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact135 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1676 : ¬(T2Space (sp33)) :=
  propLogic46 _ _ _ Shared01.fact147 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1677 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact126 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1678 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact148 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1679 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact142 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1680 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic46 _ _ _ Shared01.fact115 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1681 : T1Space (OnePoint ℕ) :=
  propLogic31 _ _ Shared03.fact63 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1682 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1681 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1683 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic81 _ _ Shared03.fact55 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1684 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic14 _ _ _ fact1681 fact1683 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1685 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1682 fact1684 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1686 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ fact1685 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1687 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic42 _ _ _ fact1686 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1688 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1689 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1682 fact1684 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1690 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ fact1689 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1691 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic42 _ _ _ fact1690 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1692 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic44 _ _ _ Shared01.fact122 fact1609 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1693 : ¬(CompactSpace (sp33)) :=
  propLogic42 _ _ _ fact1612 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1694 : LocallyCompactSpace (sp33) :=
  propLogic44 _ _ _ Shared01.fact136 fact1615 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1695 : ¬(PrespectralSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact118 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1696 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic45 _ _ Shared00.fact799 («conditional_rule.closed-extension-coherent» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1697 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic44 _ _ _ fact1696 fact1621 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1698 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1699 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic46 _ _ _ Shared01.fact149 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1700 : ¬(Finite (sp33)) :=
  propLogic46 _ _ _ Shared01.fact130 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1701 : Countable (sp33) :=
  propLogic44 _ _ _ Shared01.fact124 fact1630 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1702 : FirstCountableTopology (sp33) :=
  propLogic44 _ _ _ Shared01.fact133 fact1663 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1703 : SecondCountableTopology (sp33) :=
  propLogic44 _ _ _ Shared01.fact139 fact1668 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1704 : BaireSpace (OnePoint ℕ) :=
  propLogic26 _ _ Shared03.fact49 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1705 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1704 Shared03.fact49 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1706 : BaireSpace (sp33) :=
  propLogic44 _ _ _ Shared01.fact117 fact1705 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1707 : T0Space (sp33) :=
  propLogic44 _ _ _ Shared01.fact145 fact1637 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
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
theorem witness22 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact49, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4209 : Nat).testBit i.val) :=
  Core.mk_realises 4209 (dec_true fact49) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact75, realises22⟩
-- 11001110000010000000000: product(opc-rationals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact48, fact76, Shared01.fact695, Shared01.fact705, Shared01.fact691, Shared01.fact706, Shared01.fact701, Shared01.fact663, Shared01.fact698, Shared01.fact664, Shared01.fact677, Shared01.fact686, Shared01.fact680, Shared01.fact696, Shared01.fact683, Shared01.fact678, Shared01.fact697, Shared01.fact707, Shared01.fact692, Shared01.fact687, Shared01.fact694, Shared01.fact700, Shared01.fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true fact48) (dec_true fact76) (dec_false Shared01.fact695) (dec_false Shared01.fact705) (dec_true Shared01.fact691) (dec_true Shared01.fact706) (dec_true Shared01.fact701) (dec_false Shared01.fact663) (dec_false Shared01.fact698) (dec_false Shared01.fact664) (dec_false Shared01.fact677) (dec_false Shared01.fact686) (dec_true Shared01.fact680) (dec_false Shared01.fact696) (dec_false Shared01.fact683) (dec_false Shared01.fact678) (dec_false Shared01.fact697) (dec_false Shared01.fact707) (dec_false Shared01.fact692) (dec_false Shared01.fact687) (dec_false Shared01.fact694) (dec_false Shared01.fact700) (dec_false Shared01.fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact704, realises23⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact78, fact80, fact82, fact84, fact86, fact88, fact90, fact91, fact92, fact93, fact94, fact96, fact97, fact99, fact100, fact102, fact103, fact104, fact105, fact106, fact108, fact110, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact78) (dec_true fact80) (dec_false fact82) (dec_false fact84) (dec_true fact86) (dec_true fact88) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact114, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact115) (dec_true fact116) (dec_true fact117) (dec_false fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact138, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact162, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact186, realises80⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact210, realises147⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact211, fact212, fact213, fact214, fact216, fact219, fact220, fact221, fact224, fact226, fact228, fact230, fact232, fact234, fact236, fact238, fact240, fact241, fact242, fact244, fact246, fact248, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact216) (dec_true fact219) (dec_true fact220) (dec_false fact221) (dec_false fact224) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_true fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact244) (dec_false fact246) (dec_false fact248) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact252, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact253, fact254, fact255, fact256, fact215, fact218, fact217, fact257, fact223, fact225, fact227, fact229, fact231, fact233, fact235, fact237, fact239, fact258, fact259, fact243, fact245, fact247, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact215) (dec_true fact218) (dec_true fact217) (dec_false fact257) (dec_false fact223) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_true fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact258) (dec_false fact259) (dec_true fact243) (dec_false fact245) (dec_false fact247) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact251, realises152⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact77, fact79, fact81, fact83, fact85, fact87, fact89, fact260, fact261, fact262, fact263, fact95, fact264, fact98, fact265, fact101, fact266, fact267, fact268, fact269, fact107, fact109, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact77) (dec_true fact79) (dec_false fact81) (dec_false fact83) (dec_true fact85) (dec_true fact87) (dec_false fact89) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact95) (dec_false fact264) (dec_false fact98) (dec_false fact265) (dec_true fact101) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact107) (dec_false fact109) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact113, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact278, fact280, fact283, fact284, fact288, fact289, fact290, fact292, fact293, fact297, fact298, fact302, fact303, fact304, fact305, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_true fact275) (dec_true fact276) (dec_false fact278) (dec_false fact280) (dec_false fact283) (dec_false fact284) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact292) (dec_true fact293) (dec_false fact297) (dec_false fact298) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact307, realises177⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact331, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact333, fact335, fact336, fact337, fact339, fact341, fact343, fact345, fact347, fact349, fact351, fact353, fact354, fact356, fact358, fact360, fact362, fact363, fact365, fact367, fact369, fact371, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact333) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact339) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_false fact347) (dec_false fact349) (dec_false fact351) (dec_false fact353) (dec_true fact354) (dec_false fact356) (dec_false fact358) (dec_true fact360) (dec_false fact362) (dec_false fact363) (dec_false fact365) (dec_true fact367) (dec_false fact369) (dec_false fact371) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact375, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact332, fact376, fact377, fact378, fact338, fact340, fact342, fact344, fact346, fact348, fact350, fact352, fact379, fact355, fact357, fact359, fact361, fact380, fact364, fact366, fact368, fact370, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact332) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_true fact338) (dec_false fact340) (dec_false fact342) (dec_false fact344) (dec_false fact346) (dec_false fact348) (dec_false fact350) (dec_false fact352) (dec_true fact379) (dec_false fact355) (dec_false fact357) (dec_true fact359) (dec_false fact361) (dec_false fact380) (dec_false fact364) (dec_true fact366) (dec_false fact368) (dec_false fact370) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact374, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_true fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact404, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact428, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_true fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact452, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared00.fact314, Shared01.fact689, Shared00.fact310, Shared00.fact318, Shared01.fact690, Shared00.fact319, Shared01.fact684, Shared00.fact280, Shared00.fact315, Shared00.fact284, Shared00.fact283, Shared01.fact685, Shared01.fact679, Shared01.fact681, Shared01.fact682, Shared00.fact296, Shared00.fact313, Shared00.fact320, Shared00.fact308, Shared00.fact281, Shared01.fact693, Shared01.fact699, Shared01.fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared00.fact314) (dec_true Shared01.fact689) (dec_true Shared00.fact310) (dec_false Shared00.fact318) (dec_true Shared01.fact690) (dec_true Shared00.fact319) (dec_true Shared01.fact684) (dec_false Shared00.fact280) (dec_false Shared00.fact315) (dec_false Shared00.fact284) (dec_false Shared00.fact283) (dec_false Shared01.fact685) (dec_true Shared01.fact679) (dec_false Shared01.fact681) (dec_false Shared01.fact682) (dec_true Shared00.fact296) (dec_false Shared00.fact313) (dec_false Shared00.fact320) (dec_false Shared00.fact308) (dec_true Shared00.fact281) (dec_false Shared01.fact693) (dec_false Shared01.fact699) (dec_false Shared01.fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared01.fact703, realises192⟩
-- 00000000000111111000100: sum(nat-top-scott, product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness315 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact453, fact454, fact455, fact456, fact461, fact463, fact465, fact466, fact468, fact470, fact472, fact477, fact481, fact483, fact486, fact489, fact490, fact491, fact492, fact495, fact498, fact502, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises315 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  Core.mk_realises 1177600 (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact461) (dec_false fact463) (dec_false fact465) (dec_false fact466) (dec_false fact468) (dec_false fact470) (dec_false fact472) (dec_true fact477) (dec_true fact481) (dec_true fact483) (dec_true fact486) (dec_true fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact495) (dec_true fact498) (dec_false fact502) (dec_false fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact506, realises315⟩
-- 10000000000111111000100: product(cofinite-naturals, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness316 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact508, fact510, fact511, fact512, fact460, fact462, fact464, fact513, fact467, fact469, fact471, fact476, fact480, fact482, fact485, fact488, fact487, fact514, fact515, fact494, fact497, fact501, fact503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises316 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  Core.mk_realises 1177601 (dec_true fact508) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact460) (dec_false fact462) (dec_false fact464) (dec_false fact513) (dec_false fact467) (dec_false fact469) (dec_false fact471) (dec_true fact476) (dec_true fact480) (dec_true fact482) (dec_true fact485) (dec_true fact488) (dec_true fact487) (dec_false fact514) (dec_false fact515) (dec_false fact494) (dec_true fact497) (dec_false fact501) (dec_false fact503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact505, realises316⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact525, fact528, fact530, fact532, fact534, fact536, fact538, fact540, fact543, fact545, fact546, fact547, fact549, fact551, fact553, fact554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact525) (dec_true fact528) (dec_false fact530) (dec_false fact532) (dec_true fact534) (dec_true fact536) (dec_true fact538) (dec_true fact540) (dec_true fact543) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact549) (dec_true fact551) (dec_false fact553) (dec_false fact554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact556, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact557, fact558, fact559, fact560, fact562, fact564, fact566, fact567, fact569, fact572, fact575, fact577, fact579, fact581, fact583, fact585, fact587, fact588, fact589, fact591, fact593, fact595, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact562) (dec_false fact564) (dec_false fact566) (dec_false fact567) (dec_true fact569) (dec_true fact572) (dec_true fact575) (dec_true fact577) (dec_true fact579) (dec_true fact581) (dec_true fact583) (dec_true fact585) (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_false fact591) (dec_true fact593) (dec_false fact595) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact599, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact600, fact601, fact602, fact603, fact561, fact563, fact565, fact604, fact568, fact571, fact574, fact576, fact578, fact580, fact582, fact584, fact586, fact605, fact606, fact590, fact592, fact594, fact596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact561) (dec_false fact563) (dec_false fact565) (dec_true fact604) (dec_true fact568) (dec_true fact571) (dec_true fact574) (dec_true fact576) (dec_true fact578) (dec_true fact580) (dec_true fact582) (dec_true fact584) (dec_true fact586) (dec_false fact605) (dec_false fact606) (dec_false fact590) (dec_true fact592) (dec_false fact594) (dec_false fact596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact598, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact608, fact609, fact610, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact629, fact631, fact633, fact634, fact635, fact636, fact637, fact639, fact641, fact643, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_false fact619) (dec_true fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_false fact643) (dec_true fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact648, realises510⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_true fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact672, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact674, fact677, fact678, fact679, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact689, fact691, fact693, fact695, fact697, fact699, fact700, fact701, fact702, fact703, fact704, fact706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact674) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact689) (dec_true fact691) (dec_false fact693) (dec_false fact695) (dec_false fact697) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact708, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact710, fact712, fact713, fact714, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact724, fact726, fact728, fact730, fact732, fact734, fact735, fact736, fact737, fact738, fact739, fact741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact710) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact724) (dec_true fact726) (dec_false fact728) (dec_false fact730) (dec_false fact732) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact743, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact744, fact745, fact747, fact749, fact750, fact753, fact754, fact756, fact758, fact760, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact770, fact772, fact774, fact776, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact744) (dec_false fact745) (dec_false fact747) (dec_false fact749) (dec_true fact750) (dec_true fact753) (dec_true fact754) (dec_false fact756) (dec_false fact758) (dec_false fact760) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact770) (dec_false fact772) (dec_false fact774) (dec_false fact776) (dec_false fact778) (dec_true fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact780, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact709, fact711, fact746, fact748, fact715, fact752, fact751, fact755, fact757, fact759, fact761, fact723, fact725, fact727, fact729, fact731, fact733, fact769, fact771, fact773, fact775, fact777, fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact709) (dec_true fact711) (dec_false fact746) (dec_false fact748) (dec_true fact715) (dec_true fact752) (dec_true fact751) (dec_false fact755) (dec_false fact757) (dec_false fact759) (dec_false fact761) (dec_false fact723) (dec_true fact725) (dec_false fact727) (dec_false fact729) (dec_false fact731) (dec_false fact733) (dec_false fact769) (dec_false fact771) (dec_false fact773) (dec_false fact775) (dec_false fact777) (dec_true fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact742, realises522⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact781, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact781) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact806, realises523⟩
-- 00000000101101000000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness537 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises537 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  Core.mk_realises 4205824 (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_false fact816) (dec_true fact817) (dec_true fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow537 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact830, realises537⟩
-- 00001110101101000000001: sum(discrete-reals, sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness538 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact832, fact834, fact836, fact838, fact840, fact842, fact844, fact846, fact848, fact850, fact852, fact854, fact855, fact857, fact859, fact861, fact862, fact864, fact865, fact866, fact868, fact869, fact871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises538 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  Core.mk_realises 4205936 (dec_false fact832) (dec_false fact834) (dec_false fact836) (dec_false fact838) (dec_true fact840) (dec_true fact842) (dec_true fact844) (dec_false fact846) (dec_true fact848) (dec_false fact850) (dec_true fact852) (dec_true fact854) (dec_false fact855) (dec_true fact857) (dec_false fact859) (dec_false fact861) (dec_false fact862) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact868) (dec_false fact869) (dec_true fact871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow538 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact873, realises538⟩
-- 00000000001111000000001: sum(product(poset-two-zeros, unit-interval-scott), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness549 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises549 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  Core.mk_realises 4209664 (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact896)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow549 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact897, realises549⟩
-- 00000000101111000000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness550 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises550 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  Core.mk_realises 4209920 (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_true fact908) (dec_true fact909) (dec_true fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_true fact920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow550 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact921, realises550⟩
-- 00001110101111000000001: sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness551 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact831, fact833, fact835, fact837, fact839, fact841, fact843, fact845, fact847, fact849, fact851, fact853, fact922, fact856, fact858, fact860, fact923, fact863, fact924, fact925, fact867, fact926, fact870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises551 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  Core.mk_realises 4210032 (dec_false fact831) (dec_false fact833) (dec_false fact835) (dec_false fact837) (dec_true fact839) (dec_true fact841) (dec_true fact843) (dec_false fact845) (dec_true fact847) (dec_false fact849) (dec_true fact851) (dec_true fact853) (dec_true fact922) (dec_true fact856) (dec_false fact858) (dec_false fact860) (dec_false fact923) (dec_false fact863) (dec_false fact924) (dec_false fact925) (dec_false fact867) (dec_false fact926) (dec_true fact870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow551 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact872, realises551⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_true fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact950, realises589⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact607, fact951, fact952, fact953, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact628, fact630, fact632, fact954, fact955, fact956, fact957, fact638, fact640, fact642, fact645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false fact607) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact618) (dec_true fact620) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_true fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact638) (dec_false fact640) (dec_false fact642) (dec_true fact645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact647, realises592⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact981, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1005, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_true fact1011) (dec_true fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1029, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_true fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1053, realises604⟩
-- 00000000100010010000001: open-extension(sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness606 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1054, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises606 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  Core.mk_realises 4231424 (dec_false fact1054) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow606 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1078, realises606⟩
-- 00000000101101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness620 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises620 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  Core.mk_realises 4238592 (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_true fact1089) (dec_true fact1090) (dec_false fact1091) (dec_true fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow620 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1102, realises620⟩
-- 00001110101101010000001: sum(discrete-reals, sum(unit-interval-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness621 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises621 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  Core.mk_realises 4238704 (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_true fact1108) (dec_true fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_true fact1113) (dec_true fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow621 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1126, realises621⟩
-- 00000000101111010000001: sum(unit-interval-scott, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness633 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises633 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  Core.mk_realises 4242688 (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow633 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1150, realises633⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1174, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1175, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1175) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1199, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1200, fact1201, fact1202, fact1203, fact1204, fact1207, fact1208, fact1209, fact1211, fact1213, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1225, fact1227, fact1229, fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_true fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1211) (dec_false fact1213) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1225) (dec_false fact1227) (dec_false fact1229) (dec_true fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1231, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact673, fact676, fact1232, fact1233, fact680, fact1206, fact1205, fact1234, fact1210, fact1212, fact1214, fact688, fact690, fact692, fact694, fact696, fact698, fact1235, fact1236, fact1224, fact1226, fact1228, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact673) (dec_false fact676) (dec_false fact1232) (dec_false fact1233) (dec_true fact680) (dec_true fact1206) (dec_true fact1205) (dec_false fact1234) (dec_false fact1210) (dec_false fact1212) (dec_false fact1214) (dec_false fact688) (dec_true fact690) (dec_false fact692) (dec_false fact694) (dec_false fact696) (dec_false fact698) (dec_false fact1235) (dec_false fact1236) (dec_true fact1224) (dec_false fact1226) (dec_false fact1228) (dec_true fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact707, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1260, realises692⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1284, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1308, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1332, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared00.fact273, Shared00.fact263, Shared00.fact269, Shared00.fact276, Shared00.fact264, Shared00.fact277, Shared00.fact272, fact277, fact279, fact282, fact281, fact287, Shared00.fact254, fact286, fact291, Shared00.fact253, fact296, Shared00.fact278, fact301, Shared00.fact262, Shared00.fact268, Shared00.fact271, Shared00.fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared00.fact273) (dec_true Shared00.fact263) (dec_false Shared00.fact269) (dec_false Shared00.fact276) (dec_true Shared00.fact264) (dec_true Shared00.fact277) (dec_true Shared00.fact272) (dec_false fact277) (dec_false fact279) (dec_false fact282) (dec_false fact281) (dec_false fact287) (dec_true Shared00.fact254) (dec_false fact286) (dec_false fact291) (dec_true Shared00.fact253) (dec_false fact296) (dec_false Shared00.fact278) (dec_false fact301) (dec_true Shared00.fact262) (dec_false Shared00.fact268) (dec_false Shared00.fact271) (dec_true Shared00.fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared00.fact275, realises724⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1334, fact1336, fact1340, fact1343, fact1345, fact1348, fact1351, fact1353, fact1355, fact1357, fact1358, fact1360, fact1362, fact1364, fact1366, fact1368, fact1370, fact1374, fact1376, fact1378, fact1380, fact1382, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1334) (dec_false fact1336) (dec_false fact1340) (dec_false fact1343) (dec_false fact1345) (dec_false fact1348) (dec_false fact1351) (dec_false fact1353) (dec_true fact1355) (dec_false fact1357) (dec_false fact1358) (dec_true fact1360) (dec_true fact1362) (dec_true fact1364) (dec_false fact1366) (dec_false fact1368) (dec_false fact1370) (dec_false fact1374) (dec_false fact1376) (dec_false fact1378) (dec_true fact1380) (dec_false fact1382) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1386, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1333, fact1335, fact1339, fact1342, fact1344, fact1347, fact1350, fact1352, fact1354, fact1356, fact1387, fact1359, fact1361, fact1363, fact1365, fact1367, fact1369, fact1373, fact1375, fact1377, fact1379, fact1381, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1333) (dec_false fact1335) (dec_false fact1339) (dec_false fact1342) (dec_false fact1344) (dec_false fact1347) (dec_false fact1350) (dec_false fact1352) (dec_true fact1354) (dec_false fact1356) (dec_true fact1387) (dec_true fact1359) (dec_true fact1361) (dec_true fact1363) (dec_false fact1365) (dec_false fact1367) (dec_false fact1369) (dec_false fact1373) (dec_false fact1375) (dec_false fact1377) (dec_true fact1379) (dec_false fact1381) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1385, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1388, fact1389, fact1390, fact1391, fact1393, fact1395, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1393) (dec_false fact1395) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_true fact1414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1415, realises802⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_true fact1438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1439, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_false fact1461) (dec_true fact1462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1463, realises808⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1464, fact1466, fact1468, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1485, fact1487, fact1488, fact1489, fact1490, fact1491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1464) (dec_false fact1466) (dec_false fact1468) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1485) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_true fact1491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1492, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_false fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506) (dec_false fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_true fact1515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1516, realises847⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_true fact1526) (dec_true fact1527) (dec_true fact1528) (dec_true fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_true fact1539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1540, realises873⟩
-- 10000000000111111000101: closed-extension(product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness878 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1541, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises878 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  Core.mk_realises 5371905 (dec_true fact1541) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_true fact1564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow878 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1565, realises878⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact516, fact1465, fact1467, fact1469, fact1392, fact1394, fact1396, fact524, fact527, fact529, fact531, fact533, fact535, fact537, fact539, fact542, fact544, fact1484, fact1486, fact548, fact550, fact552, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact516) (dec_false fact1465) (dec_false fact1467) (dec_false fact1469) (dec_false fact1392) (dec_false fact1394) (dec_false fact1396) (dec_false fact524) (dec_true fact527) (dec_false fact529) (dec_false fact531) (dec_true fact533) (dec_true fact535) (dec_true fact537) (dec_true fact539) (dec_true fact542) (dec_true fact544) (dec_false fact1484) (dec_false fact1486) (dec_false fact548) (dec_true fact550) (dec_false fact552) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact555, realises879⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_true fact1588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1589, realises882⟩
-- 10000001111111111000101: omega-one-two-copies-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness883 : (TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := ⟨fact507, fact509, fact1338, fact1341, fact457, fact1346, fact1349, fact473, fact526, fact570, fact573, fact475, fact479, fact474, fact484, fact541, fact478, fact1372, fact1337, fact493, fact496, fact500, fact644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises883 : Core.studyRow (TopologyByExample.OmegaOneTwoCopiesAlexSpace) = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  Core.mk_realises 5373825 (dec_true fact507) (dec_false fact509) (dec_false fact1338) (dec_false fact1341) (dec_false fact457) (dec_false fact1346) (dec_false fact1349) (dec_true fact473) (dec_true fact526) (dec_true fact570) (dec_true fact573) (dec_true fact475) (dec_true fact479) (dec_true fact474) (dec_true fact484) (dec_true fact541) (dec_true fact478) (dec_false fact1372) (dec_false fact1337) (dec_false fact493) (dec_true fact496) (dec_false fact500) (dec_true fact644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow883 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneTwoCopiesAlexSpace), inferInstance, fact499, realises883⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1591, fact1593, fact1594, fact1595, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1611, fact1614, fact1617, fact1619, fact1623, fact1626, fact1627, fact1628, fact1632, fact1633, fact1634, fact1635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false fact1591) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1611) (dec_false fact1614) (dec_true fact1617) (dec_false fact1619) (dec_true fact1623) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1639, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1665, fact1670, fact1671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_true fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1665) (dec_true fact1670) (dec_false fact1671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1672, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1687, fact1688, fact1691, fact1692, fact1693, fact1694, fact1695, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1687) (dec_false fact1688) (dec_false fact1691) (dec_true fact1692) (dec_false fact1693) (dec_true fact1694) (dec_false fact1695) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1707, realises1126⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
