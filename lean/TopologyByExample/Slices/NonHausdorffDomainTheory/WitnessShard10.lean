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
import TopologyByExample.Theorems.RightOrderTopologies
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
import TopologyByExample.Theorems.TriageBatch3Theorems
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
private noncomputable abbrev sp9 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp10 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp11 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp12 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp14 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp17 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp18 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp23 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp25 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp26 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp28 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp29 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp31 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp32 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp33 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp34 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp35 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp38 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp39 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp40 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp42 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp43 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp45 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp46 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp48 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp49 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp50 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp51 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp56 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp57 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp58 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp59 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp60 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp61 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp62 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp63 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp64 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp66 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp67 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp41) :=
  propLogic72 _ _ _ Shared00.fact326 Shared03.fact595 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1 : ¬(T1Space (sp41)) :=
  propLogic73 _ _ _ Shared03.fact598 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic73 _ _ _ Shared03.fact590 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact3 : ¬(T2Space (sp41)) :=
  propLogic71 _ _ _ Shared00.fact330 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp41) :=
  propLogic72 _ _ _ Shared01.fact630 Shared03.fact587 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic73 _ _ _ Shared03.fact601 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic73 _ _ _ Shared03.fact592 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic71 _ _ _ Shared00.fact292 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic71 _ _ _ Shared00.fact327 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic71 _ _ _ Shared00.fact296 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic71 _ _ _ Shared00.fact295 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic71 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact12 : CompactSpace (sp41) :=
  propLogic72 _ _ _ Shared01.fact619 Shared03.fact578 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic71 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp41)) :=
  propLogic71 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic73 _ _ _ Shared03.fact576 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic71 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic71 _ _ _ Shared00.fact332 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact18 : ¬(Finite (sp41)) :=
  propLogic71 _ _ _ Shared00.fact320 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact19 : ¬(Countable (sp41)) :=
  propLogic73 _ _ _ Shared03.fact586 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp41)) :=
  propLogic71 _ _ _ Shared01.fact633 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp41)) :=
  propLogic71 _ _ _ Shared01.fact639 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact22 : ¬(BaireSpace (sp41)) :=
  propLogic71 _ _ _ Shared01.fact615 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact23 : T0Space (sp41) :=
  propLogic72 _ _ _ Shared01.fact643 Shared03.fact596 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp46) :=
  propLogic72 _ _ _ Shared00.fact326 Shared03.fact559 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp46) :=
  propLogic72 _ _ _ Shared01.fact629 Shared03.fact562 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic73 _ _ _ Shared03.fact549 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp46)) :=
  propLogic71 _ _ _ Shared00.fact330 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp46) :=
  propLogic72 _ _ _ Shared01.fact630 Shared03.fact545 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic73 _ _ _ Shared03.fact564 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic73 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic71 _ _ _ Shared00.fact292 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic71 _ _ _ Shared00.fact327 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic71 _ _ _ Shared00.fact296 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic71 _ _ _ Shared00.fact295 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic71 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : CompactSpace (sp46) :=
  propLogic72 _ _ _ Shared01.fact619 Shared03.fact535 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic71 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp46)) :=
  propLogic71 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic73 _ _ _ Shared03.fact533 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic71 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic71 _ _ _ Shared00.fact332 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp46)) :=
  propLogic71 _ _ _ Shared00.fact320 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp46)) :=
  propLogic73 _ _ _ Shared03.fact542 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp46)) :=
  propLogic71 _ _ _ Shared01.fact633 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp46)) :=
  propLogic71 _ _ _ Shared01.fact639 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp46)) :=
  propLogic71 _ _ _ Shared01.fact615 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp46) :=
  propLogic72 _ _ _ Shared01.fact643 Shared03.fact561 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp59) :=
  propLogic46 _ _ _ Shared00.fact326 Shared03.fact515 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact49 : TopologyByExample.TDSpace (sp36) :=
  propLogic47 _ _ fact48 («conditional_rule.open-extension-t-d» (X := (sp59)))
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
private theorem condition52 : Nonempty (sp59) := by
  have h104 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h104
  have h106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h106
  have h102 : Nonempty (sp59) := inferInstance
  exact h102
private theorem fact53 : ¬(T1Space (sp36)) :=
  have _h107 : Nonempty (sp59) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h110 : Nonempty (sp59) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact55 : ¬(T2Space (sp36)) :=
  have _h113 : Nonempty (sp59) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact56 : TopologyByExample.DSpace (sp36) :=
  propLogic47 _ _ Shared01.fact631 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic47 _ _ Shared01.fact646 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact58 : TopologyByExample.SoberSpace (sp36) :=
  propLogic47 _ _ Shared01.fact641 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic42 _ _ Shared01.fact603 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic42 _ _ Shared01.fact638 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact604 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact617 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact626 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact64 : CompactSpace (sp36) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact65 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact636 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact66 : ¬(PrespectralSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact623 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact618 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact637 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h142 : Nonempty (sp59) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact70 : ¬(Finite (sp36)) :=
  propLogic42 _ _ Shared01.fact632 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact71 : ¬(Countable (sp36)) :=
  propLogic42 _ _ Shared01.fact627 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact72 : ¬(FirstCountableTopology (sp36)) :=
  propLogic42 _ _ Shared01.fact634 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact73 : ¬(SecondCountableTopology (sp36)) :=
  propLogic42 _ _ Shared01.fact640 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact74 : ¬(BaireSpace (sp36)) :=
  propLogic42 _ _ Shared01.fact616 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact75 : T0Space (sp36) :=
  propLogic47 _ _ Shared01.fact644 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact76 : T1Space (sp59) :=
  propLogic46 _ _ _ Shared01.fact629 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : TopologyByExample.TDSpace (sp31) :=
  propLogic69 _ _ _ Shared03.fact294 Shared01.fact316 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact78 : TopologyByExample.TDSpace (sp25) :=
  propLogic72 _ _ _ Shared01.fact374 fact77 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact79 : T1Space (sp31) :=
  propLogic69 _ _ _ Shared03.fact284 Shared01.fact253 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact80 : T1Space (sp25) :=
  propLogic72 _ _ _ Shared01.fact377 fact79 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic73 _ _ _ fact81 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact83 : ¬(T2Space (sp31)) :=
  propLogic41 _ _ _ Shared00.fact229 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact84 : ¬(T2Space (sp25)) :=
  propLogic73 _ _ _ fact83 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact85 : TopologyByExample.DSpace (sp31) :=
  propLogic69 _ _ _ Shared03.fact285 Shared01.fact290 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact86 : TopologyByExample.DSpace (sp25) :=
  propLogic72 _ _ _ Shared01.fact365 fact85 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact87 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic69 _ _ _ Shared03.fact298 Shared01.fact286 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact88 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic72 _ _ _ Shared01.fact378 fact87 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact321 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact90 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic73 _ _ _ fact89 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact91 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic71 _ _ _ Shared01.fact339 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic71 _ _ _ Shared01.fact371 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact93 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic71 _ _ _ Shared01.fact346 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact94 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic71 _ _ _ Shared01.fact355 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact95 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact287 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact96 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic73 _ _ _ fact95 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact97 : ¬(CompactSpace (sp25)) :=
  propLogic71 _ _ _ Shared01.fact359 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact98 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact258 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact99 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic73 _ _ _ fact98 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact100 : ¬(PrespectralSpace (sp25)) :=
  propLogic71 _ _ _ Shared01.fact360 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact101 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic69 _ _ _ Shared03.fact274 Shared01.fact276 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic72 _ _ _ Shared01.fact358 fact101 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic71 _ _ _ Shared01.fact369 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact104 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic71 _ _ _ Shared01.fact379 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact105 : ¬(Finite (sp25)) :=
  propLogic71 _ _ _ Shared01.fact367 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact106 : ¬(Countable (sp25)) :=
  propLogic71 _ _ _ Shared01.fact363 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact107 : ¬(FirstCountableTopology (sp31)) :=
  propLogic41 _ _ _ Shared01.fact296 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(FirstCountableTopology (sp25)) :=
  propLogic73 _ _ _ fact107 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact109 : ¬(SecondCountableTopology (sp31)) :=
  propLogic41 _ _ _ Shared01.fact319 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(SecondCountableTopology (sp25)) :=
  propLogic73 _ _ _ fact109 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact111 : ¬(BaireSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact271 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(BaireSpace (sp25)) :=
  propLogic73 _ _ _ fact111 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact113 : T0Space (sp31) :=
  propLogic69 _ _ _ Shared03.fact296 Shared01.fact324 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : T0Space (sp25) :=
  propLogic72 _ _ _ Shared01.fact376 fact113 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp31)))
private theorem fact115 : TopologyByExample.TDSpace (sp55) :=
  propLogic69 _ _ _ Shared00.fact326 Shared02.fact394 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact116 : ¬(T1Space (sp55)) :=
  propLogic41 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact117 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact415 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact118 : ¬(T2Space (sp55)) :=
  propLogic41 _ _ _ Shared03.fact427 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact119 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact403 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact120 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact414 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact121 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact421 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact122 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic49 _ _ _ Shared00.fact292 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact405 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact296 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact125 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact295 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact126 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic49 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact127 : CompactSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact619 Shared03.fact390 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact128 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic49 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact129 : ¬(PrespectralSpace (sp55)) :=
  propLogic49 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact130 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic69 _ _ _ Shared00.fact308 Shared01.fact75 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact131 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact132 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact435 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact133 : ¬(Finite (sp55)) :=
  propLogic41 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact134 : ¬(Countable (sp55)) :=
  propLogic41 _ _ _ Shared03.fact401 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact135 : ¬(FirstCountableTopology (sp55)) :=
  propLogic49 _ _ _ Shared01.fact633 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact136 : ¬(SecondCountableTopology (sp55)) :=
  propLogic41 _ _ _ Shared03.fact419 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact137 : ¬(BaireSpace (sp55)) :=
  propLogic49 _ _ _ Shared01.fact615 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact138 : T0Space (sp55) :=
  propLogic69 _ _ _ Shared01.fact643 Shared03.fact413 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact139 : TopologyByExample.TDSpace (sp68) :=
  propLogic70 _ _ _ Shared00.fact326 Shared03.fact558 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact140 : T1Space (sp68) :=
  propLogic70 _ _ _ Shared01.fact629 Shared03.fact543 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact141 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic62 _ _ _ Shared03.fact589 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact142 : ¬(T2Space (sp68)) :=
  propLogic62 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact143 : TopologyByExample.DSpace (sp68) :=
  propLogic70 _ _ _ Shared01.fact630 Shared03.fact544 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact144 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic62 _ _ _ Shared03.fact555 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact145 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic62 _ _ _ Shared03.fact556 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact146 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic62 _ _ _ Shared02.fact226 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact147 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic62 _ _ _ Shared02.fact259 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact148 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic62 _ _ _ Shared02.fact233 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact149 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic62 _ _ _ Shared02.fact232 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact150 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic58 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact151 : CompactSpace (sp68) :=
  propLogic70 _ _ _ Shared01.fact619 Shared03.fact534 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact152 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic58 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact153 : ¬(PrespectralSpace (sp68)) :=
  propLogic58 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact154 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic70 _ _ _ Shared00.fact308 Shared02.fact239 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact155 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic58 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact156 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic62 _ _ _ Shared03.fact603 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact157 : ¬(Finite (sp68)) :=
  propLogic62 _ _ _ Shared02.fact252 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact158 : ¬(Countable (sp68)) :=
  propLogic62 _ _ _ Shared03.fact585 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact159 : ¬(FirstCountableTopology (sp68)) :=
  propLogic62 _ _ _ Shared03.fact547 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact160 : ¬(SecondCountableTopology (sp68)) :=
  propLogic62 _ _ _ Shared03.fact553 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact161 : ¬(BaireSpace (sp68)) :=
  propLogic58 _ _ _ Shared01.fact615 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact162 : T0Space (sp68) :=
  propLogic70 _ _ _ Shared01.fact643 Shared03.fact560 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact163 : TopologyByExample.TDSpace (sp40) :=
  propLogic72 _ _ _ Shared00.fact326 Shared02.fact487 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact164 : ¬(T1Space (sp40)) :=
  propLogic73 _ _ _ Shared02.fact490 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact165 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic73 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact166 : ¬(T2Space (sp40)) :=
  propLogic71 _ _ _ Shared00.fact330 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact167 : TopologyByExample.DSpace (sp40) :=
  propLogic72 _ _ _ Shared01.fact630 Shared02.fact470 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact168 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic73 _ _ _ Shared02.fact493 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact169 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic73 _ _ _ Shared02.fact486 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact170 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic71 _ _ _ Shared00.fact292 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic71 _ _ _ Shared00.fact327 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic71 _ _ _ Shared00.fact296 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic71 _ _ _ Shared00.fact295 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact174 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact175 : CompactSpace (sp40) :=
  propLogic72 _ _ _ Shared01.fact619 Shared02.fact462 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact176 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact177 : ¬(PrespectralSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact178 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic73 _ _ _ Shared02.fact460 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic71 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic71 _ _ _ Shared00.fact332 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact181 : ¬(Finite (sp40)) :=
  propLogic71 _ _ _ Shared00.fact320 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact182 : Countable (sp40) :=
  propLogic72 _ _ _ Shared00.fact293 Shared02.fact469 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact183 : ¬(FirstCountableTopology (sp40)) :=
  propLogic71 _ _ _ Shared01.fact633 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact184 : ¬(SecondCountableTopology (sp40)) :=
  propLogic71 _ _ _ Shared01.fact639 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact185 : ¬(BaireSpace (sp40)) :=
  propLogic71 _ _ _ Shared01.fact615 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact186 : T0Space (sp40) :=
  propLogic72 _ _ _ Shared01.fact643 Shared02.fact489 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact187 : TopologyByExample.TDSpace (sp57) :=
  propLogic46 _ _ _ Shared00.fact326 Shared03.fact594 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition188 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h382 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h382
private theorem fact189 : ¬(T1Space (sp57)) :=
  have _h381 : Nonempty (OnePoint ℚ) := condition50
  have _h383 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared03.fact597 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h386 : Nonempty (OnePoint ℚ) := condition50
  have _h387 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic55 _ _ _ Shared02.fact180 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact191 : ¬(T2Space (sp57)) :=
  have _h390 : Nonempty (OnePoint ℚ) := condition50
  have _h391 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared02.fact187 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact192 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h394 : Nonempty (OnePoint ℚ) := condition50
  have _h395 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic49 _ _ _ Shared00.fact292 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h398 : Nonempty (OnePoint ℚ) := condition50
  have _h399 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared02.fact190 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact194 : ¬(Finite (sp57)) :=
  have _h402 : Nonempty (OnePoint ℚ) := condition50
  have _h403 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared02.fact178 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact195 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic41 _ _ _ Shared01.fact256 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact317 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact260 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact259 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact199 : ¬(CompactSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact267 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact200 : ¬(PrespectralSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact279 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact201 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic41 _ _ _ Shared01.fact309 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact202 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic41 _ _ _ Shared00.fact231 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact203 : ¬(Finite (sp31)) :=
  propLogic41 _ _ _ Shared01.fact292 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact204 : Countable (sp31) :=
  propLogic69 _ _ _ Shared03.fact283 Shared01.fact263 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact205 : TopologyByExample.TDSpace (sp64) :=
  propLogic70 _ _ _ Shared01.fact811 Shared03.fact294 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp66)))
private theorem fact206 : T1Space (sp64) :=
  propLogic70 _ _ _ Shared01.fact628 Shared03.fact284 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp66)))
private theorem fact207 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic62 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact208 : ¬(T2Space (sp64)) :=
  propLogic62 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp66)))
private theorem fact209 : TopologyByExample.DSpace (sp64) :=
  propLogic70 _ _ _ Shared01.fact807 Shared03.fact285 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact210 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic70 _ _ _ Shared01.fact814 Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp66)))
private theorem fact211 : TopologyByExample.SoberSpace (sp64) :=
  propLogic70 _ _ _ Shared01.fact805 Shared03.fact293 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp66)))
private theorem fact212 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic0 _ _ Shared03.fact289 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp66)))
private theorem fact213 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic62 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp66)))
private theorem fact214 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic11 _ _ _ Shared03.fact294 fact212 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp66)))
private theorem fact215 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic62 _ _ _ fact214 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp66)))
private theorem fact216 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic6 _ _ _ Shared03.fact283 Shared03.fact292 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp66)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp66)))
private theorem fact218 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic62 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact219 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic62 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact220 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact280 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact221 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic35 _ _ _ _ _ _ _ _ _ _ fact220 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact222 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic10 _ _ _ Shared03.fact293 fact221 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp66)))
private theorem fact223 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic62 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact224 : ¬(CompactSpace (sp64)) :=
  propLogic58 _ _ _ Shared01.fact797 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact225 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic62 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact226 : ¬(PrespectralSpace (sp66)) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp66)))
private theorem fact227 : ¬(PrespectralSpace (sp64)) :=
  propLogic62 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp66)))
private theorem fact228 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic70 _ _ _ Shared01.fact796 Shared03.fact274 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp66)))
private theorem fact229 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact280 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact230 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact231 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic12 _ _ fact230 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact232 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic62 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp66)))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic62 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp66)))
private theorem fact234 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic20 _ _ _ Shared03.fact276 Shared03.fact279 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact235 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact234 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact236 : ¬(Finite (sp66)) :=
  propLogic13 _ _ fact235 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact237 : ¬(Finite (sp64)) :=
  propLogic62 _ _ _ fact236 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp66)))
private theorem fact238 : Countable (sp64) :=
  propLogic70 _ _ _ Shared01.fact608 Shared03.fact283 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact239 : ¬(FirstCountableTopology (sp64)) :=
  propLogic62 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact240 : ¬(SecondCountableTopology (sp64)) :=
  propLogic62 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact241 : ¬(BaireSpace (sp64)) :=
  propLogic58 _ _ _ Shared01.fact614 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp66)))
private theorem fact242 : T0Space (sp64) :=
  propLogic70 _ _ _ Shared01.fact642 Shared03.fact296 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp66)))
private theorem fact243 : TopologyByExample.TDSpace (sp62) :=
  propLogic69 _ _ _ Shared00.fact326 Shared02.fact163 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact244 : ¬(T1Space (sp62)) :=
  propLogic41 _ _ _ Shared02.fact164 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact245 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact157 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact246 : ¬(T2Space (sp62)) :=
  propLogic41 _ _ _ Shared02.fact165 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact247 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact154 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact248 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact161 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact249 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact162 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact250 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic49 _ _ _ Shared00.fact292 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact251 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic49 _ _ _ Shared00.fact327 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact252 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic49 _ _ _ Shared00.fact296 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact253 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic49 _ _ _ Shared00.fact295 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact254 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact255 : CompactSpace (sp62) :=
  propLogic69 _ _ _ Shared01.fact619 Shared02.fact149 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact256 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact257 : ¬(PrespectralSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact258 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic69 _ _ _ Shared00.fact308 Shared02.fact148 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact259 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic49 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact167 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact261 : ¬(Finite (sp62)) :=
  propLogic41 _ _ _ Shared02.fact155 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact262 : Countable (sp62) :=
  propLogic69 _ _ _ Shared00.fact293 Shared02.fact153 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact263 : ¬(FirstCountableTopology (sp62)) :=
  propLogic49 _ _ _ Shared01.fact633 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact264 : ¬(SecondCountableTopology (sp62)) :=
  propLogic49 _ _ _ Shared01.fact639 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact265 : ¬(BaireSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact145 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact266 : T0Space (sp62) :=
  propLogic69 _ _ _ Shared01.fact643 Shared02.fact160 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact267 : TopologyByExample.TDSpace (sp67) :=
  propLogic70 _ _ _ Shared00.fact326 Shared03.fact514 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact268 : TopologyByExample.TDSpace (sp54) :=
  propLogic47 _ _ fact267 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty (sp67) := by
  have h555 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h555
  have h554 : Nonempty (sp67) := inferInstance
  exact h554
private theorem fact270 : ¬(T1Space (sp54)) :=
  have _h556 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h559 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact272 : ¬(T2Space (sp54)) :=
  have _h562 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact273 : TopologyByExample.DSpace (sp67) :=
  propLogic70 _ _ _ Shared01.fact630 Shared03.fact493 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact274 : TopologyByExample.DSpace (sp54) :=
  propLogic47 _ _ fact273 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact275 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic62 _ _ _ Shared03.fact511 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic42 _ _ fact275 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic62 _ _ _ Shared03.fact512 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact278 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic42 _ _ fact277 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact279 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic62 _ _ _ Shared02.fact444 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact280 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic42 _ _ fact279 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact281 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic62 _ _ _ Shared02.fact483 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic42 _ _ fact281 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic62 _ _ _ Shared02.fact452 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact284 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic42 _ _ fact283 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact285 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic62 _ _ _ Shared02.fact451 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact286 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic42 _ _ fact285 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact287 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic58 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact288 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic42 _ _ fact287 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact289 : CompactSpace (sp54) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact290 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic58 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact291 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic42 _ _ fact290 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact292 : ¬(PrespectralSpace (sp67)) :=
  propLogic58 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact293 : ¬(PrespectralSpace (sp54)) :=
  propLogic42 _ _ fact292 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact294 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic70 _ _ _ Shared00.fact308 Shared01.fact116 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact295 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic47 _ _ fact294 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic58 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact297 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic42 _ _ fact296 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact298 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h615 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact299 : ¬(Finite (sp67)) :=
  propLogic62 _ _ _ Shared02.fact473 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact300 : ¬(Finite (sp54)) :=
  propLogic42 _ _ fact299 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact301 : Countable (sp67) :=
  propLogic70 _ _ _ Shared00.fact293 Shared03.fact470 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact302 : Countable (sp54) :=
  propLogic47 _ _ fact301 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact303 : ¬(FirstCountableTopology (sp67)) :=
  propLogic58 _ _ _ Shared01.fact633 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact304 : ¬(FirstCountableTopology (sp54)) :=
  propLogic42 _ _ fact303 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact305 : ¬(SecondCountableTopology (sp67)) :=
  propLogic58 _ _ _ Shared01.fact639 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact306 : ¬(SecondCountableTopology (sp54)) :=
  propLogic42 _ _ fact305 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact307 : ¬(BaireSpace (sp67)) :=
  propLogic62 _ _ _ Shared03.fact474 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact308 : ¬(BaireSpace (sp54)) :=
  propLogic42 _ _ fact307 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact309 : T0Space (sp67) :=
  propLogic70 _ _ _ Shared01.fact643 Shared03.fact517 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact310 : T0Space (sp54) :=
  propLogic47 _ _ fact309 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact311 : T1Space (sp67) :=
  propLogic70 _ _ _ Shared01.fact629 Shared03.fact471 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact312 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic62 _ _ _ Shared02.fact478 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact313 : ¬(T2Space (sp67)) :=
  propLogic62 _ _ _ Shared02.fact491 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact314 : CompactSpace (sp67) :=
  propLogic70 _ _ _ Shared01.fact619 Shared03.fact479 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic62 _ _ _ Shared02.fact495 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact316 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact317 : ¬(T1Space (sp61)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact318 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact319 : ¬(T2Space (sp61)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact320 : TopologyByExample.DSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact380 Shared01.fact630 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact321 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact382 Shared00.fact331 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact322 : TopologyByExample.SoberSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact381 Shared01.fact624 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact323 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact324 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic62 _ _ _ Shared00.fact327 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact325 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic62 _ _ _ Shared00.fact296 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact326 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic62 _ _ _ Shared00.fact295 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact327 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic62 _ _ _ Shared01.fact625 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact328 : CompactSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact391 Shared01.fact619 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact329 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic62 _ _ _ Shared01.fact621 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact330 : ¬(PrespectralSpace (sp61)) :=
  propLogic62 _ _ _ Shared01.fact622 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact331 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact795 Shared00.fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact332 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic62 _ _ _ Shared00.fact325 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact334 : ¬(Finite (sp61)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact335 : Countable (sp61) :=
  propLogic70 _ _ _ Shared03.fact409 Shared00.fact293 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact336 : ¬(FirstCountableTopology (sp61)) :=
  propLogic62 _ _ _ Shared01.fact633 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact337 : ¬(SecondCountableTopology (sp61)) :=
  propLogic62 _ _ _ Shared01.fact639 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact338 : ¬(BaireSpace (sp61)) :=
  propLogic62 _ _ _ Shared01.fact615 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact339 : T0Space (sp61) :=
  propLogic70 _ _ _ Shared03.fact367 Shared01.fact643 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact340 : TopologyByExample.TDSpace (sp65) :=
  propLogic47 _ _ Shared00.fact326 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact341 : ¬(T1Space (sp65)) :=
  have _h702 : Nonempty (OnePoint ℚ) := condition50
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact342 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h705 : Nonempty (OnePoint ℚ) := condition50
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact343 : ¬(T2Space (sp65)) :=
  have _h708 : Nonempty (OnePoint ℚ) := condition50
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact344 : TopologyByExample.DSpace (sp65) :=
  propLogic47 _ _ Shared01.fact630 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact345 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic47 _ _ Shared00.fact331 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact346 : TopologyByExample.SoberSpace (sp65) :=
  propLogic47 _ _ Shared01.fact624 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact347 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic42 _ _ Shared00.fact292 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact348 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic42 _ _ Shared00.fact327 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact349 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic42 _ _ Shared00.fact296 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact350 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic42 _ _ Shared00.fact295 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact351 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic42 _ _ Shared01.fact625 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact352 : CompactSpace (sp65) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact353 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic42 _ _ Shared01.fact621 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact354 : ¬(PrespectralSpace (sp65)) :=
  propLogic42 _ _ Shared01.fact622 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact355 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic47 _ _ Shared00.fact308 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact356 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic42 _ _ Shared00.fact325 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h737 : Nonempty (OnePoint ℚ) := condition50
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact358 : ¬(Finite (sp65)) :=
  propLogic42 _ _ Shared00.fact320 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact359 : Countable (sp65) :=
  propLogic47 _ _ Shared00.fact293 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact360 : ¬(FirstCountableTopology (sp65)) :=
  propLogic42 _ _ Shared01.fact633 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact361 : ¬(SecondCountableTopology (sp65)) :=
  propLogic42 _ _ Shared01.fact639 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact362 : ¬(BaireSpace (sp65)) :=
  propLogic42 _ _ Shared01.fact615 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact363 : T0Space (sp65) :=
  propLogic47 _ _ Shared01.fact643 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact364 : TopologyByExample.TDSpace (sp60) :=
  propLogic70 _ _ _ Shared00.fact326 Shared03.fact294 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact365 : T1Space (sp60) :=
  propLogic70 _ _ _ Shared01.fact629 Shared03.fact284 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic62 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact367 : ¬(T2Space (sp60)) :=
  propLogic62 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact368 : TopologyByExample.DSpace (sp60) :=
  propLogic70 _ _ _ Shared01.fact630 Shared03.fact285 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact369 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic70 _ _ _ Shared00.fact331 Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact370 : TopologyByExample.SoberSpace (sp60) :=
  propLogic70 _ _ _ Shared01.fact624 Shared03.fact293 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact371 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic62 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact372 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic62 _ _ _ fact214 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact373 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic62 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact374 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic62 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact375 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic62 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact376 : CompactSpace (sp60) :=
  propLogic70 _ _ _ Shared01.fact619 Shared03.fact275 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact377 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic62 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact378 : ¬(PrespectralSpace (sp60)) :=
  propLogic62 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact379 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic70 _ _ _ Shared00.fact308 Shared03.fact274 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact380 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic62 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact381 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic62 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact382 : ¬(Finite (sp60)) :=
  propLogic62 _ _ _ fact236 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact383 : Countable (sp60) :=
  propLogic70 _ _ _ Shared00.fact293 Shared03.fact283 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact384 : ¬(FirstCountableTopology (sp60)) :=
  propLogic62 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact385 : ¬(SecondCountableTopology (sp60)) :=
  propLogic62 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact386 : ¬(BaireSpace (sp60)) :=
  propLogic58 _ _ _ Shared01.fact615 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact387 : T0Space (sp60) :=
  propLogic70 _ _ _ Shared01.fact643 Shared03.fact296 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp66)))
private theorem fact388 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact389 : ¬(T1Space (sp27)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact390 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact391 : ¬(T2Space (sp27)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact392 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition393 : Nonempty (CofiniteTopology ℕ) := by
  have h810 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h810
  have h809 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h810
    exact (inferInstance))
  exact h809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition394 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := by
  have h812 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
  exact h812
private theorem fact395 : ¬(TopologyByExample.DSpace (sp53)) :=
  have _h811 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h813 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic41 _ _ _ fact392 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact396 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic73 _ _ _ fact395 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h818 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h819 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic50 _ _ _ _ _ Shared03.fact511 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact398 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic73 _ _ _ fact397 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact399 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h824 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h825 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic49 _ _ _ Shared03.fact512 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic73 _ _ _ fact399 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h832 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h833 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic50 _ _ _ _ _ Shared02.fact483 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact403 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic73 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h838 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h839 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic49 _ _ _ Shared02.fact452 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact405 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic73 _ _ _ fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact406 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h844 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h845 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic49 _ _ _ Shared02.fact451 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact407 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic73 _ _ _ fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact408 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
private theorem fact409 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact410 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact409 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact411 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic46 _ _ _ Shared03.fact487 fact410 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact412 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact398 fact411 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact413 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
private theorem fact414 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact413 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact415 : CompactSpace (sp53) :=
  propLogic46 _ _ _ Shared03.fact479 fact414 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact416 : CompactSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact391 fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact417 : LocallyCompactSpace (sp53) :=
  propLogic46 _ _ _ Shared03.fact486 fact409 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact418 : LocallyCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact379 fact417 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact419 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact413 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact420 : PrespectralSpace (sp53) :=
  propLogic46 _ _ _ Shared03.fact483 fact419 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact421 : PrespectralSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact394 fact420 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact422 : TopologicalSpace.NoetherianSpace (sp53) :=
  propLogic46 _ _ _ Shared03.fact482 fact413 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact423 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic1 _ _ fact422 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp53)))
private theorem fact424 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact795 fact423 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact425 : TopologicalSpace.NoetherianSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact387 fact422 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact426 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact427 : ¬(Finite (sp27)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact428 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
private theorem fact429 : ¬(Countable (sp53)) :=
  have _h886 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h887 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic41 _ _ _ fact428 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact430 : ¬(Countable (sp27)) :=
  propLogic73 _ _ _ fact429 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact431 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact432 : FirstCountableTopology (sp53) :=
  propLogic46 _ _ _ Shared03.fact499 fact431 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact433 : FirstCountableTopology (sp27) :=
  propLogic72 _ _ _ Shared03.fact411 fact432 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact434 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
private theorem fact435 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic110 _ _ _ _ fact434 fact413 fact428 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact436 : ¬(SecondCountableTopology (sp53)) :=
  have _h900 : Nonempty (CofiniteTopology ℕ) := condition393
  propLogic12 _ _ fact435 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact437 : ¬(SecondCountableTopology (sp27)) :=
  propLogic73 _ _ _ fact436 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact438 : ¬(BaireSpace (sp53)) :=
  have _h905 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h906 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic44 _ _ _ _ _ _ _ Shared03.fact474 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact439 : ¬(BaireSpace (sp27)) :=
  propLogic73 _ _ _ fact438 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact440 : T0Space (sp53) :=
  propLogic46 _ _ _ Shared03.fact517 fact434 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact441 : T0Space (sp27) :=
  propLogic72 _ _ _ Shared03.fact367 fact440 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact442 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic7 _ _ _ fact434 fact408 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact443 : TopologyByExample.TDSpace (sp53) :=
  propLogic46 _ _ _ Shared03.fact514 fact442 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact444 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
private theorem fact445 : ¬(T1Space (sp53)) :=
  have _h918 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h919 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic41 _ _ _ fact444 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact446 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h922 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h923 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic51 _ _ _ Shared02.fact478 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact447 : ¬(T2Space (sp53)) :=
  have _h926 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h927 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic49 _ _ _ Shared02.fact491 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact448 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h930 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h931 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic49 _ _ _ Shared02.fact444 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact449 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h934 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h935 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic49 _ _ _ Shared02.fact495 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact450 : ¬(Finite (sp53)) :=
  have _h938 : Nonempty (CofiniteTopology ℕ) := condition393
  have _h939 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  propLogic49 _ _ _ Shared02.fact473 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact451 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic58 _ _ _ Shared03.fact706 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact452 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic62 _ _ _ fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact453 : ¬(T1Space (sp14)) :=
  propLogic58 _ _ _ Shared02.fact164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact454 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic58 _ _ _ Shared02.fact157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact455 : ¬(T2Space (sp14)) :=
  propLogic58 _ _ _ Shared02.fact165 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact456 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic58 _ _ _ Shared02.fact154 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact457 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic58 _ _ _ Shared02.fact161 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact458 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic58 _ _ _ Shared02.fact162 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact459 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic58 _ _ _ Shared03.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact460 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic62 _ _ _ fact459 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact461 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
private theorem fact462 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact731 fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact463 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic70 _ _ _ Shared02.fact158 fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact464 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic58 _ _ _ Shared03.fact710 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact465 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic62 _ _ _ fact464 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact466 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic58 _ _ _ Shared03.fact709 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact467 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic62 _ _ _ fact466 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact468 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact719 fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact469 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic70 _ _ _ Shared02.fact152 fact468 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact470 : CompactSpace (sp34) :=
  propLogic70 _ _ _ Shared02.fact426 fact414 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact471 : CompactSpace (sp14) :=
  propLogic70 _ _ _ Shared02.fact149 fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact472 : LocallyCompactSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact718 fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact473 : LocallyCompactSpace (sp14) :=
  propLogic70 _ _ _ Shared02.fact151 fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact474 : PrespectralSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact717 fact419 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact475 : PrespectralSpace (sp14) :=
  propLogic70 _ _ _ Shared02.fact150 fact474 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact476 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact413 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact899 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact478 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic70 _ _ _ Shared02.fact148 fact477 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact479 : TopologicalSpace.NoetherianSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact716 fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact480 : TopologicalSpace.NoetherianSpace (sp14) :=
  propLogic70 _ _ _ Shared02.fact147 fact479 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact481 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic58 _ _ _ Shared02.fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact482 : ¬(Finite (sp14)) :=
  propLogic58 _ _ _ Shared02.fact155 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact483 : ¬(Countable (sp34)) :=
  propLogic62 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact484 : ¬(Countable (sp14)) :=
  propLogic62 _ _ _ fact483 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact485 : FirstCountableTopology (sp34) :=
  propLogic70 _ _ _ Shared03.fact724 fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact486 : FirstCountableTopology (sp14) :=
  propLogic70 _ _ _ Shared02.fact156 fact485 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact487 : ¬(SecondCountableTopology (sp34)) :=
  propLogic62 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact488 : ¬(SecondCountableTopology (sp14)) :=
  propLogic62 _ _ _ fact487 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact489 : ¬(BaireSpace (sp14)) :=
  propLogic58 _ _ _ Shared02.fact145 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact490 : T0Space (sp34) :=
  propLogic70 _ _ _ Shared03.fact705 fact434 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact491 : T0Space (sp14) :=
  propLogic70 _ _ _ Shared02.fact160 fact490 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp34)))
private theorem fact492 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact493 : ¬(T1Space (sp19)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact495 : ¬(T2Space (sp19)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact496 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact154 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact497 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic62 _ _ _ fact496 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact161 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic62 _ _ _ fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact162 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact501 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic62 _ _ _ fact500 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact502 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact503 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact158 fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact504 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic70 _ _ _ Shared02.fact868 fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact505 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact506 : TopologyByExample.BSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact144 fact505 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact507 : TopologyByExample.BSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact375 fact506 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact508 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact505 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact509 : TopologyByExample.CSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact146 fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact510 : TopologyByExample.CSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact378 fact509 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact511 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact152 fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact512 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact398 fact511 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact513 : CompactSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact149 fact414 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact514 : CompactSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact391 fact513 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact515 : LocallyCompactSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact151 fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact516 : LocallyCompactSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact379 fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact517 : PrespectralSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact150 fact419 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact518 : PrespectralSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact394 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact519 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact148 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact520 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact795 fact519 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact521 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact147 fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact522 : TopologicalSpace.NoetherianSpace (sp19) :=
  propLogic70 _ _ _ Shared03.fact387 fact521 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact523 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact524 : ¬(Finite (sp19)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact525 : ¬(Countable (sp44)) :=
  propLogic41 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact526 : ¬(Countable (sp19)) :=
  propLogic62 _ _ _ fact525 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact527 : FirstCountableTopology (sp44) :=
  propLogic69 _ _ _ Shared02.fact156 fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact528 : FirstCountableTopology (sp19) :=
  propLogic70 _ _ _ Shared03.fact411 fact527 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact529 : ¬(SecondCountableTopology (sp44)) :=
  propLogic41 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact530 : ¬(SecondCountableTopology (sp19)) :=
  propLogic62 _ _ _ fact529 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact531 : ¬(BaireSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact145 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact532 : ¬(BaireSpace (sp19)) :=
  propLogic62 _ _ _ fact531 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact533 : T0Space (sp44) :=
  propLogic69 _ _ _ Shared02.fact160 fact434 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact534 : T0Space (sp19) :=
  propLogic70 _ _ _ Shared03.fact367 fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact535 : TopologyByExample.TDSpace (sp44) :=
  propLogic69 _ _ _ Shared02.fact163 fact442 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact536 : ¬(T1Space (sp44)) :=
  propLogic49 _ _ _ Shared02.fact164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact538 : ¬(T2Space (sp44)) :=
  propLogic49 _ _ _ Shared02.fact165 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact539 : AlexandrovDiscrete (sp44) :=
  propLogic69 _ _ _ Shared02.fact143 fact408 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact541 : ¬(Finite (sp44)) :=
  propLogic49 _ _ _ Shared02.fact155 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact543 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic73 _ _ _ fact542 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact544 : ¬(T1Space (sp5)) :=
  propLogic71 _ _ _ Shared02.fact602 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact545 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic71 _ _ _ Shared02.fact583 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact546 : ¬(T2Space (sp5)) :=
  propLogic71 _ _ _ Shared02.fact604 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact547 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic58 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact548 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic73 _ _ _ fact547 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact549 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact96 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact550 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic73 _ _ _ fact549 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact551 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact89 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact552 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic73 _ _ _ fact551 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact553 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic62 _ _ _ Shared00.fact58 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact554 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic73 _ _ _ fact553 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact555 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic70 _ _ _ fact461 Shared00.fact85 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact556 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic72 _ _ _ Shared02.fact959 fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact557 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact63 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact558 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic73 _ _ _ fact557 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact559 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact65 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact560 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic73 _ _ _ fact559 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact561 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact74 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact562 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic73 _ _ _ fact561 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact563 : ¬(CompactSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact69 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact564 : ¬(CompactSpace (sp5)) :=
  propLogic73 _ _ _ fact563 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact565 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact80 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact566 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic73 _ _ _ fact565 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact567 : ¬(PrespectralSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact73 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact568 : ¬(PrespectralSpace (sp5)) :=
  propLogic73 _ _ _ fact567 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact569 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic71 _ _ _ Shared03.fact628 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact570 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic71 _ _ _ Shared03.fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact571 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic71 _ _ _ Shared02.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact572 : ¬(Finite (sp5)) :=
  propLogic71 _ _ _ Shared01.fact393 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact573 : ¬(Countable (sp21)) :=
  propLogic58 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact574 : ¬(Countable (sp5)) :=
  propLogic73 _ _ _ fact573 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact575 : ¬(FirstCountableTopology (sp21)) :=
  propLogic62 _ _ _ Shared00.fact77 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact576 : ¬(FirstCountableTopology (sp5)) :=
  propLogic73 _ _ _ fact575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact577 : ¬(SecondCountableTopology (sp21)) :=
  propLogic62 _ _ _ Shared00.fact86 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact578 : ¬(SecondCountableTopology (sp5)) :=
  propLogic73 _ _ _ fact577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact579 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
private theorem fact580 : BaireSpace (sp21) :=
  propLogic70 _ _ _ fact579 Shared00.fact64 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact581 : BaireSpace (sp5) :=
  propLogic72 _ _ _ Shared03.fact624 fact580 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact582 : T0Space (sp21) :=
  propLogic70 _ _ _ fact434 Shared00.fact93 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact583 : T0Space (sp5) :=
  propLogic72 _ _ _ Shared03.fact656 fact582 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp21)))
private theorem fact584 : TopologyByExample.TDSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact294 Shared00.fact490 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact585 : ¬(T1Space (sp11)) :=
  propLogic62 _ _ _ Shared00.fact493 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact587 : ¬(T2Space (sp11)) :=
  propLogic58 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact588 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic62 _ _ _ Shared00.fact473 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic62 _ _ _ Shared00.fact496 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic62 _ _ _ Shared00.fact488 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact591 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic58 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact592 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic58 _ _ _ fact214 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact593 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic58 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact594 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic58 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact595 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic58 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact596 : CompactSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact275 Shared00.fact463 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact597 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic58 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact598 : ¬(PrespectralSpace (sp11)) :=
  propLogic58 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact599 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic62 _ _ _ Shared00.fact461 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact600 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic58 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact601 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact602 : ¬(Finite (sp11)) :=
  propLogic58 _ _ _ fact236 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact603 : ¬(Countable (sp11)) :=
  propLogic62 _ _ _ Shared00.fact471 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact604 : ¬(FirstCountableTopology (sp11)) :=
  propLogic58 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact605 : ¬(SecondCountableTopology (sp11)) :=
  propLogic58 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact606 : BaireSpace (sp11) :=
  propLogic70 _ _ _ Shared03.fact272 Shared00.fact459 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact607 : T0Space (sp11) :=
  propLogic70 _ _ _ Shared03.fact296 Shared00.fact491 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact608 : TopologyByExample.TDSpace (sp37) :=
  propLogic46 _ _ _ Shared03.fact294 Shared03.fact594 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact609 : TopologyByExample.TDSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact558 fact608 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition610 : Nonempty (sp66) := by
  have h1257 : Nonempty (sp66) := inferInstance
  exact h1257
private theorem fact611 : ¬(T1Space (sp37)) :=
  have _h1258 : Nonempty (sp66) := condition610
  have _h1259 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared03.fact597 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact612 : ¬(T1Space (sp26)) :=
  propLogic62 _ _ _ fact611 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact613 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic58 _ _ _ Shared03.fact589 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact614 : ¬(T2Space (sp26)) :=
  propLogic58 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact615 : TopologyByExample.DSpace (sp37) :=
  propLogic46 _ _ _ Shared03.fact285 Shared03.fact570 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact616 : TopologyByExample.DSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact544 fact615 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact617 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic58 _ _ _ Shared03.fact555 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact618 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic58 _ _ _ Shared03.fact556 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact619 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic58 _ _ _ Shared02.fact226 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact620 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic58 _ _ _ Shared02.fact259 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact621 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic58 _ _ _ Shared02.fact233 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact622 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic58 _ _ _ Shared02.fact232 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact623 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  have _h1284 : Nonempty (sp66) := condition610
  have _h1285 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic49 _ _ _ fact222 («conditional_rule.product-core-compact» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact624 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic62 _ _ _ fact623 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact625 : CompactSpace (sp37) :=
  propLogic46 _ _ _ Shared03.fact275 Shared03.fact577 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact626 : CompactSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact534 fact625 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact627 : ¬(LocallyCompactSpace (sp37)) :=
  have _h1294 : Nonempty (sp66) := condition610
  have _h1295 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic51 _ _ _ fact221 («conditional_rule.product-locally-compact-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact628 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic62 _ _ _ fact627 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact629 : ¬(PrespectralSpace (sp37)) :=
  have _h1300 : Nonempty (sp66) := condition610
  have _h1301 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic49 _ _ _ fact226 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact630 : ¬(PrespectralSpace (sp26)) :=
  propLogic62 _ _ _ fact629 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact631 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h1306 : Nonempty (sp66) := condition610
  have _h1307 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic45 _ _ _ _ _ Shared03.fact575 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact632 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic62 _ _ _ fact631 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h1312 : Nonempty (sp66) := condition610
  have _h1313 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared02.fact181 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact634 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic62 _ _ _ fact633 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact635 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic58 _ _ _ Shared03.fact603 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact636 : ¬(Finite (sp26)) :=
  propLogic58 _ _ _ Shared02.fact252 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact637 : ¬(Countable (sp26)) :=
  propLogic58 _ _ _ Shared03.fact585 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact638 : ¬(FirstCountableTopology (sp26)) :=
  propLogic58 _ _ _ Shared03.fact547 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact639 : ¬(SecondCountableTopology (sp26)) :=
  propLogic58 _ _ _ Shared03.fact553 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact640 : BaireSpace (sp37) :=
  have _h1328 : Nonempty (sp66) := condition610
  have _h1329 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic52 _ _ _ _ _ _ _ Shared03.fact272 Shared03.fact567 Shared03.fact572 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact641 : BaireSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact528 fact640 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact642 : T0Space (sp37) :=
  propLogic46 _ _ _ Shared03.fact296 Shared03.fact593 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact643 : T0Space (sp26) :=
  propLogic70 _ _ _ Shared03.fact560 fact642 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp37)))
private theorem fact644 : TopologyByExample.TDSpace (sp43) :=
  propLogic46 _ _ _ Shared03.fact294 Shared03.fact515 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact645 : TopologyByExample.TDSpace (sp29) :=
  propLogic70 _ _ _ Shared03.fact558 fact644 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact646 : T1Space (sp43) :=
  propLogic46 _ _ _ Shared03.fact284 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact647 : T1Space (sp29) :=
  propLogic70 _ _ _ Shared03.fact543 fact646 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic58 _ _ _ Shared03.fact589 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact649 : ¬(T2Space (sp29)) :=
  propLogic58 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact650 : TopologyByExample.DSpace (sp43) :=
  propLogic46 _ _ _ Shared03.fact285 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact651 : TopologyByExample.DSpace (sp29) :=
  propLogic70 _ _ _ Shared03.fact544 fact650 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact652 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic58 _ _ _ Shared03.fact555 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic58 _ _ _ Shared03.fact556 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact654 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic58 _ _ _ Shared02.fact226 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact655 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic58 _ _ _ Shared02.fact259 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic58 _ _ _ Shared02.fact233 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact657 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic58 _ _ _ Shared02.fact232 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact658 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  have _h1366 : Nonempty (sp66) := condition610
  have _h1367 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic49 _ _ _ fact222 («conditional_rule.product-core-compact» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact659 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic62 _ _ _ fact658 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact660 : CompactSpace (sp43) :=
  propLogic46 _ _ _ Shared03.fact275 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact661 : CompactSpace (sp29) :=
  propLogic70 _ _ _ Shared03.fact534 fact660 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact662 : ¬(LocallyCompactSpace (sp43)) :=
  have _h1376 : Nonempty (sp66) := condition610
  have _h1377 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic51 _ _ _ fact221 («conditional_rule.product-locally-compact-factors» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact663 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic62 _ _ _ fact662 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact664 : ¬(PrespectralSpace (sp43)) :=
  have _h1382 : Nonempty (sp66) := condition610
  have _h1383 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic49 _ _ _ fact226 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact665 : ¬(PrespectralSpace (sp29)) :=
  propLogic62 _ _ _ fact664 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact666 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h1388 : Nonempty (sp66) := condition610
  have _h1389 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic45 _ _ _ _ _ Shared03.fact477 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact667 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic62 _ _ _ fact666 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact668 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h1394 : Nonempty (sp66) := condition610
  have _h1395 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact506 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic62 _ _ _ fact668 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic58 _ _ _ Shared03.fact603 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact671 : ¬(Finite (sp29)) :=
  propLogic58 _ _ _ Shared02.fact252 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact672 : ¬(Countable (sp29)) :=
  propLogic58 _ _ _ Shared03.fact585 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact673 : ¬(FirstCountableTopology (sp29)) :=
  propLogic58 _ _ _ Shared03.fact547 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact674 : ¬(SecondCountableTopology (sp29)) :=
  propLogic58 _ _ _ Shared03.fact553 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact675 : BaireSpace (sp43) :=
  have _h1410 : Nonempty (sp66) := condition610
  have _h1411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic52 _ _ _ _ _ _ _ Shared03.fact272 Shared03.fact488 Shared03.fact530 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact676 : BaireSpace (sp29) :=
  propLogic70 _ _ _ Shared03.fact528 fact675 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact677 : T0Space (sp43) :=
  propLogic46 _ _ _ Shared03.fact296 Shared03.fact518 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact678 : T0Space (sp29) :=
  propLogic70 _ _ _ Shared03.fact560 fact677 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact679 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic71 _ _ _ Shared02.fact527 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact680 : ¬(T1Space (sp23)) :=
  propLogic71 _ _ _ Shared02.fact530 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact681 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1424 : Nonempty (sp66) := condition610
  have _h1425 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic55 _ _ _ Shared03.fact503 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact682 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic73 _ _ _ fact681 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact683 : ¬(T2Space (sp43)) :=
  have _h1430 : Nonempty (sp66) := condition610
  have _h1431 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact521 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact684 : ¬(T2Space (sp23)) :=
  propLogic73 _ _ _ fact683 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact685 : TopologyByExample.DSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact517 fact650 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact686 : TopologyByExample.SoberSpace (sp43) :=
  propLogic46 _ _ _ Shared03.fact293 Shared03.fact529 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact687 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic2 _ _ fact686 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact688 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact504 fact687 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact689 : TopologyByExample.SoberSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact503 fact686 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact690 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h1446 : Nonempty (sp66) := condition610
  have _h1447 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact463 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact691 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic73 _ _ _ fact690 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact692 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h1452 : Nonempty (sp66) := condition610
  have _h1453 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic48 _ _ _ _ _ Shared03.fact508 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact693 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic73 _ _ _ fact692 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact694 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h1458 : Nonempty (sp66) := condition610
  have _h1459 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact468 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact695 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic73 _ _ _ fact694 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact696 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h1464 : Nonempty (sp66) := condition610
  have _h1465 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact467 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact697 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic73 _ _ _ fact696 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact698 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic73 _ _ _ fact658 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact699 : CompactSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact510 fact660 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact700 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic73 _ _ _ fact662 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact701 : ¬(PrespectralSpace (sp23)) :=
  propLogic73 _ _ _ fact664 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact702 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic73 _ _ _ fact666 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact703 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic73 _ _ _ fact668 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact704 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1482 : Nonempty (sp66) := condition610
  have _h1483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact461 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic73 _ _ _ fact704 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact706 : ¬(Finite (sp43)) :=
  have _h1488 : Nonempty (sp66) := condition610
  have _h1489 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact496 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact707 : ¬(Finite (sp23)) :=
  propLogic73 _ _ _ fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact708 : ¬(Countable (sp43)) :=
  have _h1494 : Nonempty (sp66) := condition610
  have _h1495 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ Shared03.fact491 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact709 : ¬(Countable (sp23)) :=
  propLogic73 _ _ _ fact708 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact710 : ¬(FirstCountableTopology (sp43)) :=
  have _h1500 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic12 _ _ Shared03.fact289 («conditional_rule.product-first-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact711 : ¬(FirstCountableTopology (sp23)) :=
  propLogic73 _ _ _ fact710 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact712 : ¬(SecondCountableTopology (sp43)) :=
  have _h1505 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic12 _ _ Shared03.fact292 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact713 : ¬(SecondCountableTopology (sp23)) :=
  propLogic73 _ _ _ fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact714 : BaireSpace (sp23) :=
  propLogic72 _ _ _ Shared01.fact832 fact675 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact715 : T0Space (sp23) :=
  propLogic72 _ _ _ Shared02.fact516 fact677 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact716 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic42 _ _ fact543 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition717 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1516 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition718 : Nonempty (sp5) := by
  have h1517 : Nonempty TopologyByExample.PosetTwoZeros := condition717
  let : Nonempty TopologyByExample.PosetTwoZeros := h1517
  have h1515 : Nonempty (sp5) := inferInstance
  exact h1515
private theorem fact719 : ¬(T1Space (sp1)) :=
  have _h1518 : Nonempty (sp5) := condition718
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1521 : Nonempty (sp5) := condition718
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact721 : ¬(T2Space (sp1)) :=
  have _h1524 : Nonempty (sp5) := condition718
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact722 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic42 _ _ fact548 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic42 _ _ fact550 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic42 _ _ fact552 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic42 _ _ fact554 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact726 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic47 _ _ fact556 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact727 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic42 _ _ fact558 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact728 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic42 _ _ fact560 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact729 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic42 _ _ fact562 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact730 : CompactSpace (sp1) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact731 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic42 _ _ fact566 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact732 : ¬(PrespectralSpace (sp1)) :=
  propLogic42 _ _ fact568 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact733 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic42 _ _ fact569 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic42 _ _ fact570 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1553 : Nonempty (sp5) := condition718
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact736 : ¬(Finite (sp1)) :=
  propLogic42 _ _ fact572 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact737 : ¬(Countable (sp1)) :=
  propLogic42 _ _ fact574 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact738 : ¬(FirstCountableTopology (sp1)) :=
  propLogic42 _ _ fact576 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact739 : ¬(SecondCountableTopology (sp1)) :=
  propLogic42 _ _ fact578 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact740 : BaireSpace (sp1) :=
  propLogic47 _ _ fact581 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact741 : T0Space (sp1) :=
  propLogic47 _ _ fact583 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact742 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic58 _ _ _ Shared01.fact899 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact743 : ¬(T1Space (sp0)) :=
  propLogic58 _ _ _ Shared01.fact902 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact744 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic58 _ _ _ Shared01.fact887 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact745 : ¬(T2Space (sp0)) :=
  propLogic58 _ _ _ Shared01.fact904 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact746 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic62 _ _ _ Shared03.fact851 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact747 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic62 _ _ _ Shared03.fact864 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact748 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic62 _ _ _ Shared03.fact859 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact749 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic58 _ _ _ Shared01.fact853 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact750 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic70 _ _ _ Shared01.fact895 Shared03.fact857 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact751 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic58 _ _ _ Shared01.fact854 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact752 : TopologyByExample.CSpace (sp0) :=
  propLogic70 _ _ _ Shared01.fact865 Shared03.fact846 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact753 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic70 _ _ _ Shared01.fact880 Shared03.fact849 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact754 : ¬(CompactSpace (sp0)) :=
  propLogic58 _ _ _ Shared01.fact874 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact755 : LocallyCompactSpace (sp0) :=
  propLogic70 _ _ _ Shared01.fact888 Shared03.fact855 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact756 : ¬(PrespectralSpace (sp0)) :=
  propLogic58 _ _ _ Shared01.fact875 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact757 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic62 _ _ _ Shared03.fact847 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact758 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic58 _ _ _ Shared01.fact890 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact759 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic58 _ _ _ Shared01.fact906 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact760 : ¬(Finite (sp0)) :=
  propLogic58 _ _ _ Shared01.fact883 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact761 : ¬(Countable (sp0)) :=
  propLogic58 _ _ _ Shared01.fact882 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact762 : ¬(FirstCountableTopology (sp0)) :=
  propLogic62 _ _ _ Shared03.fact853 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact763 : ¬(SecondCountableTopology (sp0)) :=
  propLogic58 _ _ _ Shared01.fact898 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact764 : BaireSpace (sp0) :=
  propLogic70 _ _ _ Shared01.fact859 Shared03.fact845 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact765 : T0Space (sp0) :=
  propLogic70 _ _ _ Shared01.fact901 Shared03.fact861 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact766 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic73 _ _ _ Shared03.fact682 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact767 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic73 _ _ _ fact766 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact768 : ¬(T1Space (sp18)) :=
  propLogic73 _ _ _ Shared03.fact684 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact769 : ¬(T1Space (sp8)) :=
  propLogic73 _ _ _ fact768 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact770 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic73 _ _ _ Shared03.fact676 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic73 _ _ _ fact770 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact772 : ¬(T2Space (sp18)) :=
  propLogic73 _ _ _ Shared03.fact685 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact773 : ¬(T2Space (sp8)) :=
  propLogic73 _ _ _ fact772 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact774 : TopologyByExample.DSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact943 Shared03.fact673 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact775 : TopologyByExample.DSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact80 fact774 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact776 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact945 Shared03.fact686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact777 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact89 fact776 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact778 : TopologyByExample.SoberSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact944 Shared03.fact681 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact779 : TopologyByExample.SoberSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact86 fact778 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic73 _ _ _ Shared03.fact666 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact781 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic73 _ _ _ fact780 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact782 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact956 Shared03.fact679 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact783 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact84 fact782 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact784 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic71 _ _ _ Shared03.fact940 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic73 _ _ _ fact784 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact786 : TopologyByExample.CSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact941 Shared03.fact668 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact787 : TopologyByExample.CSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact66 fact786 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact788 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact949 Shared03.fact671 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact789 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact77 fact788 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact790 : ¬(CompactSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact791 : LocallyCompactSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact942 Shared03.fact677 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact792 : LocallyCompactSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact76 fact791 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact793 : ¬(PrespectralSpace (sp18)) :=
  propLogic71 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact794 : ¬(PrespectralSpace (sp8)) :=
  propLogic73 _ _ _ fact793 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact795 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic73 _ _ _ Shared03.fact669 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact796 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic73 _ _ _ fact795 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic73 _ _ _ Shared03.fact687 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic73 _ _ _ fact798 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact800 : ¬(Finite (sp8)) :=
  propLogic71 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact801 : ¬(Countable (sp8)) :=
  propLogic71 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact802 : ¬(FirstCountableTopology (sp18)) :=
  propLogic73 _ _ _ Shared03.fact675 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact803 : ¬(FirstCountableTopology (sp8)) :=
  propLogic73 _ _ _ fact802 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact804 : ¬(SecondCountableTopology (sp8)) :=
  propLogic71 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact805 : BaireSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact946 Shared03.fact667 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact806 : BaireSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact65 fact805 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact807 : T0Space (sp18) :=
  propLogic72 _ _ _ Shared03.fact935 Shared03.fact683 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact808 : T0Space (sp8) :=
  propLogic72 _ _ _ Shared03.fact87 fact807 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp18)))
private theorem fact809 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic62 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact810 : ¬(T1Space (sp2)) :=
  propLogic62 _ _ _ Shared03.fact456 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact811 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic62 _ _ _ Shared03.fact449 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact812 : ¬(T2Space (sp2)) :=
  propLogic62 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact813 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic62 _ _ _ Shared03.fact446 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact814 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic62 _ _ _ Shared03.fact458 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact815 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic62 _ _ _ Shared03.fact453 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact816 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic62 _ _ _ Shared03.fact438 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact817 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic62 _ _ _ Shared03.fact451 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact818 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic58 _ _ _ Shared01.fact682 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact819 : TopologyByExample.CSpace (sp2) :=
  propLogic70 _ _ _ Shared01.fact689 Shared03.fact440 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact820 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic70 _ _ _ Shared01.fact695 Shared03.fact444 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact821 : CompactSpace (sp2) :=
  propLogic70 _ _ _ Shared01.fact692 Shared03.fact443 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact822 : LocallyCompactSpace (sp2) :=
  propLogic70 _ _ _ Shared01.fact699 Shared03.fact450 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact823 : ¬(PrespectralSpace (sp2)) :=
  propLogic58 _ _ _ Shared01.fact693 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact824 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic58 _ _ _ Shared01.fact690 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact825 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic58 _ _ _ Shared01.fact700 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact826 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ Shared03.fact459 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact827 : ¬(Finite (sp2)) :=
  propLogic62 _ _ _ Shared03.fact447 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact828 : ¬(Countable (sp2)) :=
  propLogic62 _ _ _ Shared03.fact445 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact829 : ¬(FirstCountableTopology (sp2)) :=
  propLogic62 _ _ _ Shared03.fact448 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact830 : ¬(SecondCountableTopology (sp2)) :=
  propLogic62 _ _ _ Shared03.fact452 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact831 : BaireSpace (sp2) :=
  propLogic70 _ _ _ Shared01.fact688 Shared03.fact439 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact832 : T0Space (sp2) :=
  propLogic70 _ _ _ Shared01.fact704 Shared03.fact455 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact833 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact860 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact834 : ¬(T1Space (sp4)) :=
  propLogic73 _ _ _ Shared03.fact862 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact854 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact836 : ¬(T2Space (sp4)) :=
  propLogic73 _ _ _ Shared03.fact863 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact837 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact851 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact838 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact864 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact839 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact859 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact840 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic73 _ _ _ Shared03.fact844 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact841 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic72 _ _ _ Shared03.fact956 Shared03.fact857 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact842 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic71 _ _ _ Shared03.fact940 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact843 : TopologyByExample.CSpace (sp4) :=
  propLogic72 _ _ _ Shared03.fact941 Shared03.fact846 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact844 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic72 _ _ _ Shared03.fact949 Shared03.fact849 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact845 : CompactSpace (sp4) :=
  propLogic72 _ _ _ Shared03.fact948 Shared03.fact848 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact846 : LocallyCompactSpace (sp4) :=
  propLogic72 _ _ _ Shared03.fact942 Shared03.fact855 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact847 : ¬(PrespectralSpace (sp4)) :=
  propLogic71 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact848 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact847 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact849 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact856 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact850 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic73 _ _ _ Shared03.fact865 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact851 : ¬(Finite (sp4)) :=
  propLogic73 _ _ _ Shared03.fact852 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact852 : ¬(Countable (sp4)) :=
  propLogic73 _ _ _ Shared03.fact850 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact853 : ¬(FirstCountableTopology (sp4)) :=
  propLogic73 _ _ _ Shared03.fact853 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact854 : ¬(SecondCountableTopology (sp4)) :=
  propLogic73 _ _ _ Shared03.fact858 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact855 : BaireSpace (sp4) :=
  propLogic72 _ _ _ Shared03.fact946 Shared03.fact845 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact856 : T0Space (sp4) :=
  propLogic72 _ _ _ Shared03.fact935 Shared03.fact861 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact857 : CompactSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact948 Shared03.fact670 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact858 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic73 _ _ _ Shared03.fact678 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact859 : ¬(Finite (sp18)) :=
  propLogic73 _ _ _ Shared03.fact674 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact860 : ¬(Countable (sp18)) :=
  propLogic73 _ _ _ Shared03.fact672 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact861 : ¬(SecondCountableTopology (sp18)) :=
  propLogic73 _ _ _ Shared03.fact680 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact862 : TopologyByExample.TDSpace (sp63) :=
  propLogic70 _ _ _ Shared01.fact374 Shared03.fact294 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact863 : T1Space (sp63) :=
  propLogic70 _ _ _ Shared01.fact377 Shared03.fact284 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact864 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic62 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact865 : ¬(T2Space (sp63)) :=
  propLogic62 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact866 : TopologyByExample.DSpace (sp63) :=
  propLogic70 _ _ _ Shared01.fact365 Shared03.fact285 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact867 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic70 _ _ _ Shared01.fact378 Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact868 : TopologyByExample.SoberSpace (sp63) :=
  propLogic70 _ _ _ Shared01.fact373 Shared03.fact293 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact869 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic62 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact870 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic62 _ _ _ fact214 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact871 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic62 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact872 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic62 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact873 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic62 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact874 : ¬(CompactSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact359 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact875 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic62 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact876 : ¬(PrespectralSpace (sp63)) :=
  propLogic62 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact877 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic70 _ _ _ Shared01.fact358 Shared03.fact274 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact878 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic62 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact879 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic62 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact880 : ¬(Finite (sp63)) :=
  propLogic62 _ _ _ fact236 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact881 : ¬(Countable (sp63)) :=
  propLogic58 _ _ _ Shared01.fact363 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact882 : ¬(FirstCountableTopology (sp63)) :=
  propLogic62 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact883 : ¬(SecondCountableTopology (sp63)) :=
  propLogic62 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact884 : BaireSpace (sp63) :=
  propLogic70 _ _ _ Shared01.fact352 Shared03.fact272 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact885 : T0Space (sp63) :=
  propLogic70 _ _ _ Shared01.fact376 Shared03.fact296 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact886 : ¬(T1Space (sp21)) :=
  propLogic62 _ _ _ Shared00.fact94 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact887 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact79 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact888 : ¬(T2Space (sp21)) :=
  propLogic62 _ _ _ Shared00.fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact889 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic70 _ _ _ fact476 Shared00.fact67 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact890 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact82 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact891 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic62 _ _ _ Shared00.fact97 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact892 : ¬(Finite (sp21)) :=
  propLogic62 _ _ _ Shared00.fact76 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact893 : TopologyByExample.TDSpace (sp32) :=
  propLogic69 _ _ _ Shared03.fact294 Shared02.fact394 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact894 : ¬(T1Space (sp32)) :=
  propLogic41 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact415 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact896 : ¬(T2Space (sp32)) :=
  propLogic41 _ _ _ Shared03.fact427 («conditional_rule.sum-t2» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact897 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact403 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact898 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact414 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact899 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact421 («conditional_rule.sum-sober» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic49 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact901 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact405 («conditional_rule.sum-scott» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic49 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact903 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic49 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact904 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic49 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact905 : CompactSpace (sp32) :=
  propLogic69 _ _ _ Shared03.fact275 Shared03.fact390 («conditional_rule.sum-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact906 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic49 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact907 : ¬(PrespectralSpace (sp32)) :=
  propLogic49 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact908 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic69 _ _ _ Shared03.fact274 Shared01.fact75 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic49 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact435 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact911 : ¬(Finite (sp32)) :=
  propLogic41 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact912 : ¬(Countable (sp32)) :=
  propLogic41 _ _ _ Shared03.fact401 («conditional_rule.sum-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact913 : ¬(FirstCountableTopology (sp32)) :=
  propLogic49 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact914 : ¬(SecondCountableTopology (sp32)) :=
  propLogic41 _ _ _ Shared03.fact419 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact915 : BaireSpace (sp32) :=
  propLogic69 _ _ _ Shared03.fact272 Shared03.fact377 («conditional_rule.sum-baire» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact916 : T0Space (sp32) :=
  propLogic69 _ _ _ Shared03.fact296 Shared03.fact413 («conditional_rule.sum-t0» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact917 : TopologyByExample.TDSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact558 Shared03.fact294 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact918 : T1Space (sp56) :=
  propLogic69 _ _ _ Shared03.fact543 Shared03.fact284 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact589 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact920 : ¬(T2Space (sp56)) :=
  propLogic49 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact921 : TopologyByExample.DSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact544 Shared03.fact285 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact922 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact555 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact923 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact556 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic49 _ _ _ Shared02.fact226 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact925 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic49 _ _ _ Shared02.fact259 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic49 _ _ _ Shared02.fact233 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact927 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic49 _ _ _ Shared02.fact232 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact928 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic41 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact929 : CompactSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact534 Shared03.fact275 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact930 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic41 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact931 : ¬(PrespectralSpace (sp56)) :=
  propLogic41 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact932 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic69 _ _ _ Shared02.fact239 Shared03.fact274 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic41 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact603 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact935 : ¬(Finite (sp56)) :=
  propLogic49 _ _ _ Shared02.fact252 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact936 : ¬(Countable (sp56)) :=
  propLogic49 _ _ _ Shared03.fact585 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact937 : ¬(FirstCountableTopology (sp56)) :=
  propLogic49 _ _ _ Shared03.fact547 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact938 : ¬(SecondCountableTopology (sp56)) :=
  propLogic49 _ _ _ Shared03.fact553 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact939 : BaireSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact528 Shared03.fact272 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact940 : T0Space (sp56) :=
  propLogic69 _ _ _ Shared03.fact560 Shared03.fact296 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp66)))
private theorem fact941 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact527 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact942 : ¬(T1Space (sp51)) :=
  propLogic58 _ _ _ Shared02.fact530 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic62 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact944 : ¬(T2Space (sp51)) :=
  propLogic62 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact945 : TopologyByExample.DSpace (sp51) :=
  propLogic70 _ _ _ Shared02.fact517 Shared03.fact285 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact946 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic70 _ _ _ Shared02.fact504 Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact947 : TopologyByExample.SoberSpace (sp51) :=
  propLogic70 _ _ _ Shared02.fact503 Shared03.fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic62 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic62 _ _ _ fact214 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic62 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic62 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact952 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic62 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact953 : CompactSpace (sp51) :=
  propLogic70 _ _ _ Shared02.fact510 Shared03.fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact954 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic62 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact955 : ¬(PrespectralSpace (sp51)) :=
  propLogic62 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact956 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic70 _ _ _ Shared01.fact834 Shared03.fact274 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic62 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic62 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact959 : ¬(Finite (sp51)) :=
  propLogic62 _ _ _ fact236 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact960 : ¬(Countable (sp51)) :=
  propLogic58 _ _ _ Shared01.fact839 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact961 : ¬(FirstCountableTopology (sp51)) :=
  propLogic62 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact962 : ¬(SecondCountableTopology (sp51)) :=
  propLogic62 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact963 : BaireSpace (sp51) :=
  propLogic70 _ _ _ Shared01.fact832 Shared03.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact964 : T0Space (sp51) :=
  propLogic70 _ _ _ Shared02.fact516 Shared03.fact296 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp66)))
private theorem fact965 : TopologyByExample.TDSpace (sp58) :=
  propLogic69 _ _ _ Shared03.fact931 Shared03.fact294 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact966 : T1Space (sp58) :=
  propLogic69 _ _ _ Shared03.fact933 Shared03.fact284 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact968 : ¬(T2Space (sp58)) :=
  propLogic41 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact969 : TopologyByExample.DSpace (sp58) :=
  propLogic69 _ _ _ Shared03.fact929 Shared03.fact285 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact970 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic69 _ _ _ Shared03.fact934 Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact971 : TopologyByExample.SoberSpace (sp58) :=
  propLogic69 _ _ _ Shared03.fact930 Shared03.fact293 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact972 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic41 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic41 _ _ _ fact214 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic41 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact975 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic41 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact976 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic41 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact977 : CompactSpace (sp58) :=
  propLogic69 _ _ _ Shared03.fact927 Shared03.fact275 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact978 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic41 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact979 : ¬(PrespectralSpace (sp58)) :=
  propLogic41 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact980 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic69 _ _ _ Shared03.fact926 Shared03.fact274 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic41 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact983 : ¬(Finite (sp58)) :=
  propLogic41 _ _ _ fact236 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact984 : ¬(Countable (sp58)) :=
  propLogic49 _ _ _ Shared03.fact928 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact985 : ¬(FirstCountableTopology (sp58)) :=
  propLogic41 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact986 : ¬(SecondCountableTopology (sp58)) :=
  propLogic41 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact987 : BaireSpace (sp58) :=
  propLogic69 _ _ _ Shared03.fact923 Shared03.fact272 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact988 : T0Space (sp58) :=
  propLogic69 _ _ _ Shared03.fact932 Shared03.fact296 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp66)))
private theorem fact989 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic42 _ _ fact542 («conditional_rule.open-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition990 : Nonempty (sp21) := by
  have h2065 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h2065
  have h2064 : Nonempty (sp21) := inferInstance
  exact h2064
private theorem fact991 : ¬(T1Space (sp7)) :=
  have _h2066 : Nonempty (sp21) := condition990
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp21)))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2069 : Nonempty (sp21) := condition990
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp21)))
private theorem fact993 : ¬(T2Space (sp7)) :=
  have _h2072 : Nonempty (sp21) := condition990
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp21)))
private theorem fact994 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic42 _ _ fact547 («conditional_rule.open-extension-d-space» (X := (sp21)))
private theorem fact995 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic42 _ _ fact549 («conditional_rule.open-extension-well-filtered» (X := (sp21)))
private theorem fact996 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic42 _ _ fact551 («conditional_rule.open-extension-sober» (X := (sp21)))
private theorem fact997 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic42 _ _ fact553 («conditional_rule.open-extension-alexandrov» (X := (sp21)))
private theorem fact998 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic47 _ _ fact555 («conditional_rule.open-extension-scott» (X := (sp21)))
private theorem fact999 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic42 _ _ fact557 («conditional_rule.open-extension-b-space» (X := (sp21)))
private theorem fact1000 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic42 _ _ fact559 («conditional_rule.open-extension-c-space» (X := (sp21)))
private theorem fact1001 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic42 _ _ fact561 («conditional_rule.open-extension-core-compact» (X := (sp21)))
private theorem fact1002 : CompactSpace (sp7) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp21)))
private theorem fact1003 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic42 _ _ fact565 («conditional_rule.open-extension-locally-compact» (X := (sp21)))
private theorem fact1004 : ¬(PrespectralSpace (sp7)) :=
  propLogic42 _ _ fact567 («conditional_rule.open-extension-compact-open-basis» (X := (sp21)))
private theorem fact1005 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic47 _ _ fact889 («conditional_rule.open-extension-coherent» (X := (sp21)))
private theorem fact1006 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic42 _ _ fact890 («conditional_rule.open-extension-noetherian» (X := (sp21)))
private theorem fact1007 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2101 : Nonempty (sp21) := condition990
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact1008 : ¬(Finite (sp7)) :=
  propLogic42 _ _ fact892 («conditional_rule.open-extension-finite» (X := (sp21)))
private theorem fact1009 : ¬(Countable (sp7)) :=
  propLogic42 _ _ fact573 («conditional_rule.open-extension-countable» (X := (sp21)))
private theorem fact1010 : ¬(FirstCountableTopology (sp7)) :=
  propLogic42 _ _ fact575 («conditional_rule.open-extension-first-countable» (X := (sp21)))
private theorem fact1011 : ¬(SecondCountableTopology (sp7)) :=
  propLogic42 _ _ fact577 («conditional_rule.open-extension-second-countable» (X := (sp21)))
private theorem fact1012 : BaireSpace (sp7) :=
  propLogic47 _ _ fact580 («conditional_rule.open-extension-baire» (X := (sp21)))
private theorem fact1013 : T0Space (sp7) :=
  propLogic47 _ _ fact582 («conditional_rule.open-extension-t0» (X := (sp21)))
private theorem fact1014 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact899 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1015 : ¬(T1Space (sp6)) :=
  propLogic58 _ _ _ Shared01.fact902 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact887 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1017 : ¬(T2Space (sp6)) :=
  propLogic58 _ _ _ Shared01.fact904 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1018 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact873 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1019 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact885 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1020 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact880 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1021 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic58 _ _ _ Shared01.fact853 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1022 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact895 Shared03.fact878 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1023 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact854 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1024 : TopologyByExample.CSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact865 Shared03.fact868 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1025 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact880 Shared03.fact871 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1026 : ¬(CompactSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact874 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1027 : LocallyCompactSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact888 Shared03.fact877 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1028 : ¬(PrespectralSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact875 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1029 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact871 Shared03.fact869 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact890 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact906 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1032 : ¬(Finite (sp6)) :=
  propLogic58 _ _ _ Shared01.fact883 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1033 : ¬(Countable (sp6)) :=
  propLogic58 _ _ _ Shared01.fact882 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1034 : ¬(FirstCountableTopology (sp6)) :=
  propLogic62 _ _ _ Shared03.fact875 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1035 : ¬(SecondCountableTopology (sp6)) :=
  propLogic58 _ _ _ Shared01.fact898 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1036 : BaireSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact859 Shared03.fact867 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1037 : T0Space (sp6) :=
  propLogic70 _ _ _ Shared01.fact901 Shared03.fact882 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1038 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic62 _ _ _ Shared03.fact264 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1039 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic73 _ _ _ fact1038 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1040 : ¬(T1Space (sp39)) :=
  propLogic62 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1041 : ¬(T1Space (sp24)) :=
  propLogic73 _ _ _ fact1040 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic62 _ _ _ Shared03.fact261 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1043 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic73 _ _ _ fact1042 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1044 : ¬(T2Space (sp39)) :=
  propLogic62 _ _ _ Shared03.fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1045 : ¬(T2Space (sp24)) :=
  propLogic73 _ _ _ fact1044 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1046 : TopologyByExample.DSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact943 Shared03.fact251 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1047 : TopologyByExample.DSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact80 fact1046 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1048 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact945 Shared03.fact253 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1049 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact89 fact1048 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1050 : TopologyByExample.SoberSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact944 Shared03.fact252 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1051 : TopologyByExample.SoberSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact86 fact1050 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1052 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic62 _ _ _ Shared03.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1053 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic73 _ _ _ fact1052 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1054 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact956 Shared03.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1055 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact84 fact1054 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1056 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic58 _ _ _ Shared03.fact940 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1057 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic73 _ _ _ fact1056 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1058 : TopologyByExample.CSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact941 Shared03.fact249 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1059 : TopologyByExample.CSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact66 fact1058 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1060 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact949 Shared03.fact258 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1061 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact77 fact1060 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1062 : ¬(CompactSpace (sp24)) :=
  propLogic71 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1063 : LocallyCompactSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact942 Shared03.fact250 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1064 : LocallyCompactSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact76 fact1063 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1065 : ¬(PrespectralSpace (sp39)) :=
  propLogic58 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1066 : ¬(PrespectralSpace (sp24)) :=
  propLogic73 _ _ _ fact1065 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1067 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact947 Shared03.fact256 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1068 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact70 fact1067 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1069 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic71 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1070 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic62 _ _ _ Shared03.fact269 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1071 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic73 _ _ _ fact1070 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1072 : ¬(Finite (sp24)) :=
  propLogic71 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1073 : ¬(Countable (sp24)) :=
  propLogic71 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1074 : ¬(FirstCountableTopology (sp39)) :=
  propLogic62 _ _ _ Shared03.fact246 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1075 : ¬(FirstCountableTopology (sp24)) :=
  propLogic73 _ _ _ fact1074 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1076 : ¬(SecondCountableTopology (sp24)) :=
  propLogic71 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1077 : BaireSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact946 Shared03.fact254 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1078 : BaireSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact65 fact1077 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1079 : T0Space (sp39) :=
  propLogic70 _ _ _ Shared03.fact935 Shared03.fact265 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1080 : T0Space (sp24) :=
  propLogic72 _ _ _ Shared03.fact87 fact1079 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact1081 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic73 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1082 : ¬(T1Space (sp9)) :=
  propLogic73 _ _ _ Shared03.fact456 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic73 _ _ _ Shared03.fact449 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1084 : ¬(T2Space (sp9)) :=
  propLogic73 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1085 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic73 _ _ _ Shared03.fact446 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1086 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic73 _ _ _ Shared03.fact458 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1087 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic73 _ _ _ Shared03.fact453 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic73 _ _ _ Shared03.fact438 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic73 _ _ _ Shared03.fact451 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic71 _ _ _ Shared03.fact940 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1091 : TopologyByExample.CSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact941 Shared03.fact440 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1092 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact949 Shared03.fact444 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1093 : CompactSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact948 Shared03.fact443 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1094 : LocallyCompactSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact942 Shared03.fact450 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1095 : ¬(PrespectralSpace (sp9)) :=
  propLogic71 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1096 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact947 Shared03.fact442 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic71 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1098 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic73 _ _ _ Shared03.fact459 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1099 : ¬(Finite (sp9)) :=
  propLogic73 _ _ _ Shared03.fact447 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1100 : ¬(Countable (sp9)) :=
  propLogic73 _ _ _ Shared03.fact445 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1101 : ¬(FirstCountableTopology (sp9)) :=
  propLogic73 _ _ _ Shared03.fact448 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1102 : ¬(SecondCountableTopology (sp9)) :=
  propLogic73 _ _ _ Shared03.fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1103 : BaireSpace (sp9) :=
  propLogic72 _ _ _ Shared03.fact946 Shared03.fact439 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1104 : T0Space (sp9) :=
  propLogic72 _ _ _ Shared03.fact935 Shared03.fact455 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1105 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact881 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1106 : ¬(T1Space (sp13)) :=
  propLogic73 _ _ _ Shared03.fact883 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1107 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact876 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1108 : ¬(T2Space (sp13)) :=
  propLogic73 _ _ _ Shared03.fact884 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1109 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact873 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1110 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact885 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1111 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact880 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1112 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic73 _ _ _ Shared03.fact866 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1113 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact956 Shared03.fact878 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1114 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic71 _ _ _ Shared03.fact940 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1115 : TopologyByExample.CSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact941 Shared03.fact868 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1116 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact949 Shared03.fact871 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1117 : CompactSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact948 Shared03.fact870 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1118 : LocallyCompactSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact942 Shared03.fact877 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1119 : ¬(PrespectralSpace (sp13)) :=
  propLogic71 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1120 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact947 Shared03.fact869 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1121 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic71 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1122 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact886 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1123 : ¬(Finite (sp13)) :=
  propLogic73 _ _ _ Shared03.fact874 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1124 : ¬(Countable (sp13)) :=
  propLogic73 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1125 : ¬(FirstCountableTopology (sp13)) :=
  propLogic73 _ _ _ Shared03.fact875 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1126 : ¬(SecondCountableTopology (sp13)) :=
  propLogic73 _ _ _ Shared03.fact879 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1127 : BaireSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact946 Shared03.fact867 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1128 : T0Space (sp13) :=
  propLogic72 _ _ _ Shared03.fact935 Shared03.fact882 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1129 : CompactSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact948 Shared03.fact257 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1130 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic58 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1131 : ¬(Finite (sp39)) :=
  propLogic62 _ _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1132 : ¬(Countable (sp39)) :=
  propLogic62 _ _ _ Shared03.fact259 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1133 : ¬(SecondCountableTopology (sp39)) :=
  propLogic62 _ _ _ Shared03.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1134 : TopologyByExample.TDSpace (sp12) :=
  propLogic70 _ _ _ Shared03.fact294 Shared02.fact340 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1135 : ¬(T1Space (sp12)) :=
  propLogic62 _ _ _ Shared02.fact343 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1136 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic58 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1137 : ¬(T2Space (sp12)) :=
  propLogic58 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1138 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic62 _ _ _ Shared02.fact330 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1139 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic62 _ _ _ Shared02.fact346 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1140 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic62 _ _ _ Shared02.fact338 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1141 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic58 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1142 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic58 _ _ _ fact214 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1143 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic58 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic58 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1145 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic58 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1146 : CompactSpace (sp12) :=
  propLogic70 _ _ _ Shared03.fact275 Shared02.fact323 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1147 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic58 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1148 : ¬(PrespectralSpace (sp12)) :=
  propLogic58 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1149 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic62 _ _ _ Shared02.fact321 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1150 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic58 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1151 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic58 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1152 : ¬(Finite (sp12)) :=
  propLogic58 _ _ _ fact236 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1153 : Countable (sp12) :=
  propLogic70 _ _ _ Shared03.fact283 Shared02.fact328 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1154 : ¬(FirstCountableTopology (sp12)) :=
  propLogic58 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1155 : ¬(SecondCountableTopology (sp12)) :=
  propLogic58 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1156 : BaireSpace (sp12) :=
  propLogic70 _ _ _ Shared03.fact272 Shared02.fact320 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1157 : T0Space (sp12) :=
  propLogic70 _ _ _ Shared03.fact296 Shared02.fact341 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1158 : TopologyByExample.TDSpace (sp22) :=
  propLogic47 _ _ fact163 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1159 : Nonempty (sp40) := by
  have h2407 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h2407
  have h2406 : Nonempty (sp40) := inferInstance
  exact h2406
private theorem fact1160 : ¬(T1Space (sp22)) :=
  have _h2408 : Nonempty (sp40) := condition1159
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1161 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2411 : Nonempty (sp40) := condition1159
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1162 : ¬(T2Space (sp22)) :=
  have _h2414 : Nonempty (sp40) := condition1159
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1163 : TopologyByExample.DSpace (sp22) :=
  propLogic47 _ _ fact167 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1164 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic42 _ _ fact168 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1165 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic42 _ _ fact169 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1166 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic95 _ _ fact170 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1167 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic96 _ _ _ fact171 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1168 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic42 _ _ fact172 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1169 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic42 _ _ fact173 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1170 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic42 _ _ fact174 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1171 : CompactSpace (sp22) :=
  propLogic47 _ _ fact175 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1172 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic42 _ _ fact176 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1173 : ¬(PrespectralSpace (sp22)) :=
  propLogic42 _ _ fact177 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1174 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic42 _ _ fact178 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1175 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic42 _ _ fact179 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1176 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2443 : Nonempty (sp40) := condition1159
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1177 : ¬(Finite (sp22)) :=
  propLogic42 _ _ fact181 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1178 : Countable (sp22) :=
  propLogic47 _ _ fact182 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1179 : ¬(FirstCountableTopology (sp22)) :=
  propLogic42 _ _ fact183 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1180 : ¬(SecondCountableTopology (sp22)) :=
  propLogic42 _ _ fact184 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1181 : BaireSpace (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1182 : T0Space (sp22) :=
  propLogic47 _ _ fact186 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1183 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic71 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1184 : ¬(T1Space (sp17)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1185 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic71 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1186 : ¬(T2Space (sp17)) :=
  propLogic71 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1187 : TopologyByExample.DSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact380 fact615 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1188 : TopologyByExample.SoberSpace (sp37) :=
  propLogic46 _ _ _ Shared03.fact293 Shared03.fact571 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1189 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic2 _ _ fact1188 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp37)))
private theorem fact1190 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact382 fact1189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1191 : TopologyByExample.SoberSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact381 fact1188 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1192 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic71 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1193 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h2479 : Nonempty (sp66) := condition610
  have _h2480 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic50 _ _ _ _ _ fact214 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1194 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic73 _ _ _ fact1193 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h2485 : Nonempty (sp66) := condition610
  have _h2486 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic49 _ _ _ fact217 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1196 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic73 _ _ _ fact1195 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1197 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h2491 : Nonempty (sp66) := condition610
  have _h2492 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic49 _ _ _ fact216 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic73 _ _ _ fact1197 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1199 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic73 _ _ _ fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1200 : CompactSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact391 fact625 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1201 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic73 _ _ _ fact627 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1202 : ¬(PrespectralSpace (sp17)) :=
  propLogic73 _ _ _ fact629 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1203 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic73 _ _ _ fact631 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1204 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic73 _ _ _ fact633 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1205 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic71 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1206 : ¬(Finite (sp17)) :=
  propLogic71 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1207 : Countable (sp37) :=
  propLogic46 _ _ _ Shared03.fact283 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1208 : Countable (sp17) :=
  propLogic72 _ _ _ Shared03.fact409 fact1207 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1209 : ¬(FirstCountableTopology (sp37)) :=
  have _h2517 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic12 _ _ Shared03.fact289 («conditional_rule.product-first-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1210 : ¬(FirstCountableTopology (sp17)) :=
  propLogic73 _ _ _ fact1209 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1211 : ¬(SecondCountableTopology (sp37)) :=
  have _h2522 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic12 _ _ Shared03.fact292 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1212 : ¬(SecondCountableTopology (sp17)) :=
  propLogic73 _ _ _ fact1211 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1213 : BaireSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact793 fact640 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1214 : T0Space (sp17) :=
  propLogic72 _ _ _ Shared03.fact367 fact642 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1215 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2530 : Nonempty (sp66) := condition610
  have _h2531 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic55 _ _ _ Shared02.fact180 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1216 : ¬(T2Space (sp37)) :=
  have _h2534 : Nonempty (sp66) := condition610
  have _h2535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared02.fact187 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1217 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h2538 : Nonempty (sp66) := condition610
  have _h2539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic49 _ _ _ fact212 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1218 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h2542 : Nonempty (sp66) := condition610
  have _h2543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared02.fact190 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1219 : ¬(Finite (sp37)) :=
  have _h2546 : Nonempty (sp66) := condition610
  have _h2547 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic41 _ _ _ Shared02.fact178 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1220 : TopologyByExample.TDSpace (sp49) :=
  propLogic69 _ _ _ Shared03.fact294 Shared02.fact710 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1221 : T1Space (sp49) :=
  propLogic69 _ _ _ Shared03.fact284 Shared02.fact709 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic49 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1223 : ¬(T2Space (sp49)) :=
  propLogic49 _ _ _ Shared03.fact297 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1224 : TopologyByExample.DSpace (sp49) :=
  propLogic69 _ _ _ Shared03.fact285 Shared02.fact732 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1225 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic69 _ _ _ Shared03.fact298 Shared02.fact1039 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1226 : TopologyByExample.SoberSpace (sp49) :=
  propLogic69 _ _ _ Shared03.fact293 Shared02.fact740 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic49 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic49 _ _ _ fact214 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic49 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic49 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1231 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic49 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1232 : CompactSpace (sp49) :=
  propLogic69 _ _ _ Shared03.fact275 Shared02.fact1034 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1233 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic49 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1234 : ¬(PrespectralSpace (sp49)) :=
  propLogic49 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1235 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic41 _ _ _ Shared02.fact721 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic49 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic49 _ _ _ Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1238 : ¬(Finite (sp49)) :=
  propLogic49 _ _ _ fact236 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1239 : Countable (sp49) :=
  propLogic69 _ _ _ Shared03.fact283 Shared02.fact730 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1240 : ¬(FirstCountableTopology (sp49)) :=
  propLogic49 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1241 : ¬(SecondCountableTopology (sp49)) :=
  propLogic49 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1242 : BaireSpace (sp49) :=
  propLogic69 _ _ _ Shared03.fact272 Shared02.fact718 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1243 : T0Space (sp49) :=
  propLogic69 _ _ _ Shared03.fact296 Shared02.fact743 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1244 : TopologyByExample.TDSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact294 Shared03.fact241 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(T1Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact235 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(T2Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact232 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact239 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic49 _ _ _ fact212 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic49 _ _ _ fact214 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic49 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic49 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic49 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : CompactSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact275 Shared03.fact227 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic49 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(PrespectralSpace (sp48)) :=
  propLogic49 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact274 Shared03.fact226 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic49 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact245 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : ¬(Finite (sp48)) :=
  propLogic41 _ _ _ Shared03.fact233 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : Countable (sp48) :=
  propLogic69 _ _ _ Shared03.fact283 Shared03.fact231 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(FirstCountableTopology (sp48)) :=
  propLogic49 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : ¬(SecondCountableTopology (sp48)) :=
  propLogic49 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : BaireSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact272 Shared03.fact223 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : T0Space (sp48) :=
  propLogic69 _ _ _ Shared03.fact296 Shared03.fact238 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : TopologyByExample.TDSpace (sp52) :=
  propLogic47 _ _ fact267 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1269 : ¬(T1Space (sp52)) :=
  have _h2648 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1270 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2651 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1271 : ¬(T2Space (sp52)) :=
  have _h2654 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1272 : TopologyByExample.DSpace (sp52) :=
  propLogic47 _ _ fact273 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1273 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic42 _ _ fact275 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1274 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic42 _ _ fact277 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1275 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic95 _ _ fact279 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1276 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic96 _ _ _ fact281 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1277 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic42 _ _ fact283 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1278 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic42 _ _ fact285 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1279 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic42 _ _ fact287 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1280 : CompactSpace (sp52) :=
  propLogic47 _ _ fact314 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1281 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic42 _ _ fact290 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1282 : ¬(PrespectralSpace (sp52)) :=
  propLogic42 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1283 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic47 _ _ fact294 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic42 _ _ fact296 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1285 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2683 : Nonempty (sp67) := condition269
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1286 : ¬(Finite (sp52)) :=
  propLogic42 _ _ fact299 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1287 : Countable (sp52) :=
  propLogic47 _ _ fact301 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1288 : ¬(FirstCountableTopology (sp52)) :=
  propLogic42 _ _ fact303 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1289 : ¬(SecondCountableTopology (sp52)) :=
  propLogic42 _ _ fact305 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1290 : BaireSpace (sp52) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1291 : T0Space (sp52) :=
  propLogic47 _ _ fact309 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1292 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic58 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1293 : ¬(T1Space (sp50)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1294 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1295 : ¬(T2Space (sp50)) :=
  propLogic58 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1296 : TopologyByExample.DSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact380 Shared03.fact285 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1297 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact382 Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1298 : TopologyByExample.SoberSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact381 Shared03.fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1299 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic58 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1300 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic62 _ _ _ fact214 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1301 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic62 _ _ _ fact217 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1302 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic62 _ _ _ fact216 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1303 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic62 _ _ _ fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1304 : CompactSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact391 Shared03.fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1305 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic62 _ _ _ fact221 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1306 : ¬(PrespectralSpace (sp50)) :=
  propLogic62 _ _ _ fact226 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1307 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact795 Shared03.fact274 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic62 _ _ _ fact231 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1310 : ¬(Finite (sp50)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1311 : Countable (sp50) :=
  propLogic70 _ _ _ Shared03.fact409 Shared03.fact283 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1312 : ¬(FirstCountableTopology (sp50)) :=
  propLogic62 _ _ _ Shared03.fact289 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1313 : ¬(SecondCountableTopology (sp50)) :=
  propLogic62 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1314 : BaireSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact793 Shared03.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1315 : T0Space (sp50) :=
  propLogic70 _ _ _ Shared03.fact367 Shared03.fact296 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1316 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic62 _ _ _ Shared01.fact703 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic73 _ _ _ fact1316 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1318 : ¬(T1Space (sp15)) :=
  propLogic58 _ _ _ fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1319 : ¬(T1Space (sp3)) :=
  propLogic73 _ _ _ fact1318 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1320 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
private theorem fact1321 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic11 _ _ _ fact413 fact1320 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1322 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic58 _ _ _ fact1321 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1323 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic73 _ _ _ fact1322 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1324 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1325 : ¬(T2Space (sp15)) :=
  propLogic58 _ _ _ fact1324 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1326 : ¬(T2Space (sp3)) :=
  propLogic73 _ _ _ fact1325 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1327 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic58 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1328 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic73 _ _ _ fact1327 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1329 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic21 _ _ _ fact434 fact392 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic58 _ _ _ fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1331 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic73 _ _ _ fact1330 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1332 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic0 _ _ fact1329 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1333 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic58 _ _ _ fact1332 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1334 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic73 _ _ _ fact1333 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1335 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic62 _ _ _ Shared01.fact679 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1336 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic73 _ _ _ fact1335 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1337 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic70 _ _ _ fact461 Shared01.fact701 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1338 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact731 fact1337 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic62 _ _ _ Shared01.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1340 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic73 _ _ _ fact1339 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1341 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic71 _ _ _ Shared03.fact709 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1342 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic70 _ _ _ fact410 Shared01.fact695 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1343 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact719 fact1342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1344 : CompactSpace (sp15) :=
  propLogic70 _ _ _ fact414 Shared01.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1345 : CompactSpace (sp3) :=
  propLogic72 _ _ _ Shared02.fact426 fact1344 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1346 : LocallyCompactSpace (sp15) :=
  propLogic70 _ _ _ fact409 Shared01.fact699 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1347 : LocallyCompactSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact718 fact1346 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1348 : ¬(PrespectralSpace (sp15)) :=
  propLogic62 _ _ _ Shared01.fact693 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1349 : ¬(PrespectralSpace (sp3)) :=
  propLogic73 _ _ _ fact1348 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1350 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic62 _ _ _ Shared01.fact690 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1351 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic73 _ _ _ fact1350 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic62 _ _ _ Shared01.fact700 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic73 _ _ _ fact1352 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1354 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact1324 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1355 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic5 _ _ _ fact434 fact1354 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic58 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1357 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic73 _ _ _ fact1356 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1358 : ¬(Finite (sp15)) :=
  propLogic58 _ _ _ fact1320 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1359 : ¬(Finite (sp3)) :=
  propLogic73 _ _ _ fact1358 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1360 : ¬(Countable (sp15)) :=
  propLogic58 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1361 : ¬(Countable (sp3)) :=
  propLogic73 _ _ _ fact1360 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1362 : FirstCountableTopology (sp15) :=
  propLogic70 _ _ _ fact431 Shared01.fact698 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1363 : FirstCountableTopology (sp3) :=
  propLogic72 _ _ _ Shared03.fact724 fact1362 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1364 : ¬(SecondCountableTopology (sp15)) :=
  propLogic58 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1365 : ¬(SecondCountableTopology (sp3)) :=
  propLogic73 _ _ _ fact1364 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1366 : BaireSpace (sp15) :=
  propLogic70 _ _ _ fact579 Shared01.fact688 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1367 : BaireSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact712 fact1366 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1368 : T0Space (sp15) :=
  propLogic70 _ _ _ fact434 Shared01.fact704 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1369 : T0Space (sp3) :=
  propLogic72 _ _ _ Shared03.fact705 fact1368 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp15)))
private theorem fact1370 : TopologyByExample.CSpace (sp15) :=
  propLogic70 _ _ _ fact508 Shared01.fact689 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1371 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic62 _ _ _ fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1372 : ¬(T1Space (sp16)) :=
  propLogic58 _ _ _ Shared02.fact602 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1373 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic58 _ _ _ Shared02.fact583 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1374 : ¬(T2Space (sp16)) :=
  propLogic58 _ _ _ Shared02.fact604 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1375 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic62 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1376 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic62 _ _ _ fact1375 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1377 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic62 _ _ _ fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic62 _ _ _ fact1377 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic62 _ _ _ fact1332 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1380 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic62 _ _ _ fact1379 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1381 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic62 _ _ _ fact459 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1382 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic70 _ _ _ Shared02.fact959 fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1383 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic62 _ _ _ fact464 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1384 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic62 _ _ _ fact466 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1385 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic70 _ _ _ Shared03.fact635 fact468 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1386 : CompactSpace (sp16) :=
  propLogic70 _ _ _ Shared03.fact630 fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1387 : LocallyCompactSpace (sp16) :=
  propLogic70 _ _ _ Shared03.fact634 fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1388 : PrespectralSpace (sp16) :=
  propLogic70 _ _ _ Shared03.fact632 fact474 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1389 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic58 _ _ _ Shared03.fact628 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1390 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic58 _ _ _ Shared03.fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1391 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic58 _ _ _ Shared02.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1392 : ¬(Finite (sp16)) :=
  propLogic58 _ _ _ Shared01.fact393 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1393 : ¬(Countable (sp16)) :=
  propLogic62 _ _ _ fact483 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1394 : FirstCountableTopology (sp16) :=
  propLogic70 _ _ _ Shared03.fact643 fact485 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1395 : ¬(SecondCountableTopology (sp16)) :=
  propLogic62 _ _ _ fact487 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1396 : BaireSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact712 fact579 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1397 : BaireSpace (sp16) :=
  propLogic70 _ _ _ Shared03.fact624 fact1396 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1398 : T0Space (sp16) :=
  propLogic70 _ _ _ Shared03.fact656 fact490 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp34)))
private theorem fact1399 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic62 _ _ _ Shared03.fact655 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : ¬(T1Space (sp20)) :=
  propLogic58 _ _ _ fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic58 _ _ _ fact1321 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : ¬(T2Space (sp20)) :=
  propLogic58 _ _ _ fact1324 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic58 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic58 _ _ _ fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic58 _ _ _ fact1332 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic62 _ _ _ Shared03.fact619 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic70 _ _ _ fact461 Shared03.fact650 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : TopologyByExample.BSpace (sp20) :=
  propLogic70 _ _ _ fact505 Shared03.fact622 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : TopologyByExample.CSpace (sp20) :=
  propLogic70 _ _ _ fact508 Shared03.fact627 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic70 _ _ _ fact410 Shared03.fact636 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : CompactSpace (sp20) :=
  propLogic70 _ _ _ fact414 Shared03.fact631 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1412 : LocallyCompactSpace (sp20) :=
  propLogic70 _ _ _ fact409 Shared03.fact647 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : PrespectralSpace (sp20) :=
  propLogic70 _ _ _ fact419 Shared03.fact633 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic62 _ _ _ Shared03.fact629 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic62 _ _ _ Shared03.fact649 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic58 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : ¬(Finite (sp20)) :=
  propLogic58 _ _ _ fact1320 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1418 : ¬(Countable (sp20)) :=
  propLogic58 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1419 : FirstCountableTopology (sp20) :=
  propLogic70 _ _ _ fact431 Shared03.fact644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1420 : ¬(SecondCountableTopology (sp20)) :=
  propLogic58 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : BaireSpace (sp20) :=
  propLogic70 _ _ _ fact579 Shared03.fact625 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1422 : T0Space (sp20) :=
  propLogic70 _ _ _ fact434 Shared03.fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1423 : TopologyByExample.TDSpace (sp45) :=
  propLogic70 _ _ _ Shared01.fact405 fact442 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1424 : ¬(T1Space (sp45)) :=
  propLogic62 _ _ _ fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic62 _ _ _ fact1321 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1426 : ¬(T2Space (sp45)) :=
  propLogic62 _ _ _ fact1324 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1427 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic62 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1428 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic62 _ _ _ fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1429 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic62 _ _ _ fact1332 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1430 : AlexandrovDiscrete (sp45) :=
  propLogic70 _ _ _ Shared03.fact620 fact408 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1431 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact959 fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1432 : TopologyByExample.BSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact621 fact505 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1433 : TopologyByExample.CSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact626 fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1434 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact635 fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1435 : CompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact630 fact414 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1436 : LocallyCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact634 fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1437 : PrespectralSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact632 fact419 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1438 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact628 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1439 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic62 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1441 : ¬(Finite (sp45)) :=
  propLogic62 _ _ _ fact1320 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1442 : ¬(Countable (sp45)) :=
  propLogic62 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1443 : FirstCountableTopology (sp45) :=
  propLogic70 _ _ _ Shared03.fact643 fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1444 : ¬(SecondCountableTopology (sp45)) :=
  propLogic62 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1445 : BaireSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact624 fact579 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1446 : T0Space (sp45) :=
  propLogic70 _ _ _ Shared03.fact656 fact434 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1447 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic73 _ _ _ fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1448 : ¬(T1Space (sp34)) :=
  propLogic62 _ _ _ fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1449 : ¬(T1Space (sp10)) :=
  propLogic73 _ _ _ fact1448 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic62 _ _ _ fact1321 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1451 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic73 _ _ _ fact1450 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1452 : ¬(T2Space (sp34)) :=
  propLogic62 _ _ _ fact1324 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1453 : ¬(T2Space (sp10)) :=
  propLogic73 _ _ _ fact1452 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1454 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic73 _ _ _ fact1375 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1455 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic73 _ _ _ fact1377 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1456 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic73 _ _ _ fact1379 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1457 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic73 _ _ _ fact459 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1458 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact956 fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1459 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic73 _ _ _ fact464 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1460 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic73 _ _ _ fact466 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1461 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact949 fact468 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1462 : CompactSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact948 fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1463 : LocallyCompactSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact942 fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1464 : ¬(PrespectralSpace (sp10)) :=
  propLogic71 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1465 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact947 fact477 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic71 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1467 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic62 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1468 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic73 _ _ _ fact1467 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1469 : ¬(Finite (sp34)) :=
  propLogic62 _ _ _ fact1320 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1470 : ¬(Finite (sp10)) :=
  propLogic73 _ _ _ fact1469 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1471 : ¬(Countable (sp10)) :=
  propLogic73 _ _ _ fact483 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1472 : FirstCountableTopology (sp10) :=
  propLogic72 _ _ _ Shared03.fact950 fact485 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1473 : ¬(SecondCountableTopology (sp10)) :=
  propLogic73 _ _ _ fact487 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1474 : BaireSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact946 fact1396 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1475 : T0Space (sp10) :=
  propLogic72 _ _ _ Shared03.fact935 fact490 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp34)))
private theorem fact1476 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic58 _ _ _ Shared03.fact951 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1477 : ¬(T1Space (sp35)) :=
  propLogic62 _ _ _ fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1478 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic62 _ _ _ fact1321 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1479 : ¬(T2Space (sp35)) :=
  propLogic62 _ _ _ fact1324 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1480 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic62 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1481 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic62 _ _ _ fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1482 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic62 _ _ _ fact1332 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic58 _ _ _ Shared03.fact938 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1484 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact956 fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic58 _ _ _ Shared03.fact940 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1486 : TopologyByExample.CSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact941 fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1487 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact949 fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1488 : CompactSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact948 fact414 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1489 : LocallyCompactSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact942 fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1490 : ¬(PrespectralSpace (sp35)) :=
  propLogic58 _ _ _ Shared03.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1491 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact947 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic58 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic62 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1494 : ¬(Finite (sp35)) :=
  propLogic62 _ _ _ fact1320 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1495 : ¬(Countable (sp35)) :=
  propLogic62 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1496 : FirstCountableTopology (sp35) :=
  propLogic70 _ _ _ Shared03.fact950 fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1497 : ¬(SecondCountableTopology (sp35)) :=
  propLogic62 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1498 : BaireSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact946 fact579 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1499 : T0Space (sp35) :=
  propLogic70 _ _ _ Shared03.fact935 fact434 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1500 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic58 _ _ _ Shared03.fact358 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1501 : ¬(T1Space (sp38)) :=
  propLogic62 _ _ _ fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic62 _ _ _ fact1321 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1503 : ¬(T2Space (sp38)) :=
  propLogic62 _ _ _ fact1324 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1504 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic62 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic62 _ _ _ fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic62 _ _ _ fact1332 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1507 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic58 _ _ _ Shared03.fact344 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1508 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact363 fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1509 : TopologyByExample.BSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact345 fact505 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1510 : TopologyByExample.CSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact346 fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1511 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact355 fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1512 : CompactSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact353 fact414 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1513 : LocallyCompactSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact347 fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1514 : PrespectralSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact354 fact419 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1515 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact352 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic58 _ _ _ Shared03.fact362 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic62 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1518 : ¬(Finite (sp38)) :=
  propLogic62 _ _ _ fact1320 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1519 : ¬(Countable (sp38)) :=
  propLogic62 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1520 : FirstCountableTopology (sp38) :=
  propLogic70 _ _ _ Shared03.fact357 fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1521 : ¬(SecondCountableTopology (sp38)) :=
  propLogic62 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1522 : BaireSpace (sp38) :=
  propLogic70 _ _ _ Shared03.fact351 fact579 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1523 : T0Space (sp38) :=
  propLogic70 _ _ _ Shared03.fact341 fact434 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1524 : TopologyByExample.TDSpace (sp30) :=
  propLogic47 _ _ fact443 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1525 : Nonempty (sp53) := by
  have h3163 : Nonempty (CofiniteTopology ℕ) := condition393
  let : Nonempty (CofiniteTopology ℕ) := h3163
  have h3164 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition394
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h3164
  have h3162 : Nonempty (sp53) := inferInstance
  exact h3162
private theorem fact1526 : ¬(T1Space (sp30)) :=
  have _h3165 : Nonempty (sp53) := condition1525
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3168 : Nonempty (sp53) := condition1525
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1528 : ¬(T2Space (sp30)) :=
  have _h3171 : Nonempty (sp53) := condition1525
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1529 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic42 _ _ fact395 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic42 _ _ fact397 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic42 _ _ fact399 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic95 _ _ fact448 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic96 _ _ _ fact402 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic42 _ _ fact404 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic42 _ _ fact406 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1536 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic47 _ _ fact411 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1537 : CompactSpace (sp30) :=
  propLogic47 _ _ fact415 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1538 : LocallyCompactSpace (sp30) :=
  propLogic47 _ _ fact417 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1539 : PrespectralSpace (sp30) :=
  propLogic47 _ _ fact420 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1540 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic47 _ _ fact423 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1541 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic47 _ _ fact422 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1542 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3200 : Nonempty (sp53) := condition1525
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1543 : ¬(Finite (sp30)) :=
  propLogic42 _ _ fact450 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1544 : ¬(Countable (sp30)) :=
  propLogic42 _ _ fact429 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1545 : FirstCountableTopology (sp30) :=
  propLogic47 _ _ fact432 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1546 : ¬(SecondCountableTopology (sp30)) :=
  propLogic42 _ _ fact436 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1547 : BaireSpace (sp30) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1548 : T0Space (sp30) :=
  propLogic47 _ _ fact440 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1549 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic49 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1550 : ¬(T1Space (sp42)) :=
  propLogic49 _ _ _ Shared03.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1551 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic49 _ _ _ Shared03.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1552 : ¬(T2Space (sp42)) :=
  propLogic49 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1553 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic41 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1554 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic41 _ _ _ fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1555 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic41 _ _ _ fact1332 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1556 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic49 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1557 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic69 _ _ _ Shared02.fact868 fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1558 : TopologyByExample.BSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact375 fact505 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1559 : TopologyByExample.CSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact378 fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1560 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact398 fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1561 : CompactSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact391 fact414 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1562 : LocallyCompactSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact379 fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1563 : PrespectralSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact394 fact419 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1564 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact795 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1565 : TopologicalSpace.NoetherianSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact387 fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1566 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic49 _ _ _ Shared03.fact664 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1567 : ¬(Finite (sp42)) :=
  propLogic49 _ _ _ Shared03.fact641 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1568 : ¬(Countable (sp42)) :=
  propLogic41 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1569 : FirstCountableTopology (sp42) :=
  propLogic69 _ _ _ Shared03.fact411 fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1570 : ¬(SecondCountableTopology (sp42)) :=
  propLogic41 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1571 : BaireSpace (sp42) :=
  propLogic69 _ _ _ Shared03.fact793 fact579 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1572 : T0Space (sp42) :=
  propLogic69 _ _ _ Shared03.fact367 fact434 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1573 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared01.fact826 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1574 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic49 _ _ _ fact1573 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1575 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact1576 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact1575 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1577 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h3275 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h3275
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
private theorem fact1578 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1577 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1579 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ fact1576 fact1578 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1580 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic56 _ _ _ Shared01.fact822 fact1579 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1581 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ fact1580 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1582 : ¬(T1Space (sp28)) :=
  propLogic49 _ _ _ fact1581 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1583 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic41 _ _ _ Shared01.fact657 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1584 : ¬(T2Space (sp28)) :=
  propLogic41 _ _ _ Shared01.fact668 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1585 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared01.fact823 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1586 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic49 _ _ _ fact1585 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1587 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic41 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1588 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic41 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic41 _ _ _ Shared03.fact301 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1590 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic41 _ _ _ Shared03.fact326 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1591 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic41 _ _ _ Shared03.fact304 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1592 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic41 _ _ _ Shared03.fact303 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1593 : RegularSpace (OnePoint ℕ) :=
  propLogic100 _ _ _ _ Shared03.fact37 Shared03.fact58 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact1594 : CompactSpace (OnePoint ℕ) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1595 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact1594 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1596 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic46 _ _ _ fact1593 fact1595 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1597 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1596 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint ℕ)))
private theorem fact1598 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1597 Shared03.fact45 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1599 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic69 _ _ _ fact1598 Shared01.fact821 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1600 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic69 _ _ _ fact1599 Shared03.fact315 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1601 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic121 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1602 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic49 _ _ _ fact1601 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(CompactSpace (sp28)) :=
  propLogic49 _ _ _ fact1602 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1604 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1596 Shared03.fact43 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1605 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic69 _ _ _ fact1604 Shared01.fact820 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1606 : LocallyCompactSpace (sp28) :=
  propLogic69 _ _ _ fact1605 Shared03.fact314 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1607 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic41 _ _ _ Shared01.fact816 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1608 : ¬(PrespectralSpace (sp28)) :=
  propLogic49 _ _ _ fact1607 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1609 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ Shared03.fact37 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1610 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1609 Shared03.fact39 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1611 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
private theorem fact1612 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic69 _ _ _ fact1610 fact1611 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1613 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic69 _ _ _ fact1612 Shared03.fact310 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1614 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic121 _ _ _ Shared03.fact53 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic49 _ _ _ fact1614 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1616 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic49 _ _ _ fact1615 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic41 _ _ _ Shared01.fact672 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1618 : ¬(Finite (sp28)) :=
  propLogic41 _ _ _ Shared03.fact320 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1619 : Countable (OnePoint ℕ) :=
  propLogic15 _ _ Shared03.fact46 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact1620 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1619 Shared03.fact46 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1621 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic69 _ _ _ fact1620 Shared01.fact822 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1622 : Countable (sp28) :=
  propLogic69 _ _ _ fact1621 Shared01.fact431 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1623 : ¬(FirstCountableTopology (sp28)) :=
  propLogic41 _ _ _ Shared03.fact300 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1624 : ¬(SecondCountableTopology (sp28)) :=
  propLogic41 _ _ _ Shared03.fact328 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1625 : ¬(BaireSpace (sp28)) :=
  propLogic41 _ _ _ Shared03.fact306 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1626 : T0Space (OnePoint ℕ) :=
  propLogic15 _ _ Shared03.fact56 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact1627 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1626 Shared03.fact56 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1628 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic69 _ _ _ fact1627 Shared01.fact827 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1629 : T0Space (sp28) :=
  propLogic69 _ _ _ fact1628 Shared03.fact335 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1630 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic49 _ _ _ fact1573 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1631 : ¬(T1Space (sp47)) :=
  propLogic49 _ _ _ fact1581 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact478 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1633 : ¬(T2Space (sp47)) :=
  propLogic41 _ _ _ Shared02.fact491 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1634 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic49 _ _ _ fact1585 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1635 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact511 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1636 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact512 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1637 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic41 _ _ _ Shared02.fact444 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1638 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact483 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1639 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact452 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1640 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact451 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1641 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic69 _ _ _ fact1599 Shared03.fact487 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1642 : ¬(CompactSpace (sp47)) :=
  propLogic49 _ _ _ fact1602 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1643 : LocallyCompactSpace (sp47) :=
  propLogic69 _ _ _ fact1605 Shared03.fact486 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1644 : ¬(PrespectralSpace (sp47)) :=
  propLogic49 _ _ _ fact1607 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1645 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic69 _ _ _ fact1612 Shared01.fact116 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1646 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic49 _ _ _ fact1615 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1647 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact495 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : ¬(Finite (sp47)) :=
  propLogic41 _ _ _ Shared02.fact473 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1649 : Countable (sp47) :=
  propLogic69 _ _ _ fact1621 Shared03.fact470 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1650 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3418 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3417 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic102 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact46 Shared03.fact30 h3418
    exact h3417
private theorem fact1651 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic15 _ _ Shared03.fact48 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1652 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3421 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3416 : FirstCountableTopology (OnePoint ℕ) := propLogic7 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1650 fact1651 h3421
    exact h3416
private theorem fact1653 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1652 Shared03.fact52 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1654 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic69 _ _ _ fact1653 Shared01.fact825 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1655 : FirstCountableTopology (sp47) :=
  propLogic69 _ _ _ fact1654 Shared03.fact499 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1656 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic103 _ _ _ _ _ _ _ _ Shared03.fact30 Shared03.fact46 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1657 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2 _ _ fact1656 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1658 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1657 Shared03.fact51 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1659 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic69 _ _ _ fact1658 Shared01.fact824 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1660 : SecondCountableTopology (sp47) :=
  propLogic69 _ _ _ fact1659 Shared03.fact498 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : ¬(BaireSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact474 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1662 : T0Space (sp47) :=
  propLogic69 _ _ _ fact1628 Shared03.fact517 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1663 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ Shared01.fact826 («conditional_rule.closed-extension-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1664 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic58 _ _ _ fact1663 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1665 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3446 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3447 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3446
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3447
  have h3445 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3446
    let h_nonempty := h3447
    exact (inferInstance))
  exact h3445
private theorem fact1666 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3448 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1667 : ¬(T1Space (sp33)) :=
  propLogic58 _ _ _ fact1666 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1668 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3453 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1669 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic58 _ _ _ fact1668 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1670 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3458 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1671 : ¬(T2Space (sp33)) :=
  propLogic58 _ _ _ fact1670 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1672 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ Shared01.fact823 («conditional_rule.closed-extension-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1673 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic58 _ _ _ fact1672 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1674 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic122 _ _ _ _ Shared01.fact822 Shared01.fact820 Shared01.fact816 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1675 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ fact1674 («conditional_rule.closed-extension-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1676 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic58 _ _ _ fact1675 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1677 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1674 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1678 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ fact1677 («conditional_rule.closed-extension-sober» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1679 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic58 _ _ _ fact1678 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1680 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic95 _ _ Shared01.fact818 («conditional_rule.closed-extension-alexandrov-reflection» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1681 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic58 _ _ _ fact1680 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1682 : T1Space (OnePoint ℕ) :=
  propLogic15 _ _ Shared03.fact49 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1683 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1682 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1684 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic95 _ _ Shared03.fact41 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1685 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic20 _ _ _ fact1682 fact1684 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1686 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1683 fact1685 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1687 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ fact1686 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1688 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic62 _ _ _ fact1687 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1689 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ Shared01.fact817 («conditional_rule.closed-extension-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1690 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic58 _ _ _ fact1689 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1691 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1683 fact1685 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1692 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ fact1691 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1693 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic62 _ _ _ fact1692 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1694 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic47 _ _ Shared01.fact821 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1695 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic70 _ _ _ fact1694 fact1598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1696 : ¬(CompactSpace (sp33)) :=
  propLogic62 _ _ _ fact1601 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1697 : LocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic47 _ _ Shared01.fact820 («conditional_rule.closed-extension-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1698 : LocallyCompactSpace (sp33) :=
  propLogic70 _ _ _ fact1697 fact1604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1699 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ Shared01.fact816 («conditional_rule.closed-extension-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1700 : ¬(PrespectralSpace (sp33)) :=
  propLogic58 _ _ _ fact1699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1701 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic47 _ _ fact1611 («conditional_rule.closed-extension-coherent» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1702 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic70 _ _ _ fact1701 fact1610 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1703 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ Shared01.fact816 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1704 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ fact1703 («conditional_rule.closed-extension-noetherian» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1705 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic58 _ _ _ fact1704 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1706 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3531 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1707 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic58 _ _ _ fact1706 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1708 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared01.fact827 fact1577 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1709 : ¬(Finite (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic42 _ _ fact1708 («conditional_rule.closed-extension-finite» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1710 : ¬(Finite (sp33)) :=
  propLogic58 _ _ _ fact1709 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1711 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic47 _ _ Shared01.fact822 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1712 : Countable (sp33) :=
  propLogic70 _ _ _ fact1711 fact1620 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1713 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic47 _ _ Shared01.fact825 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1714 : FirstCountableTopology (sp33) :=
  propLogic70 _ _ _ fact1713 fact1653 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1715 : SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic47 _ _ Shared01.fact824 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1716 : SecondCountableTopology (sp33) :=
  propLogic70 _ _ _ fact1715 fact1658 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1717 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1718 : BaireSpace (OnePoint ℕ) :=
  propLogic94 _ _ Shared03.fact35 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1719 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic120 _ _ _ fact1718 Shared03.fact35 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1720 : BaireSpace (sp33) :=
  propLogic70 _ _ _ fact1717 fact1719 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1721 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic47 _ _ Shared01.fact827 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1722 : T0Space (sp33) :=
  propLogic70 _ _ _ fact1721 fact1627 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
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
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact48, fact76, Shared01.fact635, Shared01.fact645, Shared01.fact631, Shared01.fact646, Shared01.fact641, Shared01.fact603, Shared01.fact638, Shared01.fact604, Shared01.fact617, Shared01.fact626, Shared01.fact620, Shared01.fact636, Shared01.fact623, Shared01.fact618, Shared01.fact637, Shared01.fact647, Shared01.fact632, Shared01.fact627, Shared01.fact634, Shared01.fact640, Shared01.fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true fact48) (dec_true fact76) (dec_false Shared01.fact635) (dec_false Shared01.fact645) (dec_true Shared01.fact631) (dec_true Shared01.fact646) (dec_true Shared01.fact641) (dec_false Shared01.fact603) (dec_false Shared01.fact638) (dec_false Shared01.fact604) (dec_false Shared01.fact617) (dec_false Shared01.fact626) (dec_true Shared01.fact620) (dec_false Shared01.fact636) (dec_false Shared01.fact623) (dec_false Shared01.fact618) (dec_false Shared01.fact637) (dec_false Shared01.fact647) (dec_false Shared01.fact632) (dec_false Shared01.fact627) (dec_false Shared01.fact634) (dec_false Shared01.fact640) (dec_false Shared01.fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact644, realises23⟩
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
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact138, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact162, realises80⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact186, realises147⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact187, fact189, fact190, fact191, Shared00.fact719, Shared00.fact728, Shared00.fact726, fact192, Shared00.fact724, Shared00.fact710, Shared00.fact712, Shared00.fact717, Shared00.fact715, Shared00.fact721, Shared00.fact716, Shared00.fact713, Shared00.fact723, fact193, fact194, Shared00.fact718, Shared00.fact720, Shared00.fact725, Shared00.fact711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact187) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true Shared00.fact719) (dec_true Shared00.fact728) (dec_true Shared00.fact726) (dec_false fact192) (dec_false Shared00.fact724) (dec_false Shared00.fact710) (dec_false Shared00.fact712) (dec_false Shared00.fact717) (dec_true Shared00.fact715) (dec_false Shared00.fact721) (dec_false Shared00.fact716) (dec_false Shared00.fact713) (dec_false Shared00.fact723) (dec_false fact193) (dec_false fact194) (dec_true Shared00.fact718) (dec_false Shared00.fact720) (dec_false Shared00.fact725) (dec_false Shared00.fact711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared00.fact727, realises152⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact77, fact79, fact81, fact83, fact85, fact87, fact89, fact195, fact196, fact197, fact198, fact95, fact199, fact98, fact200, fact101, fact201, fact202, fact203, fact204, fact107, fact109, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact77) (dec_true fact79) (dec_false fact81) (dec_false fact83) (dec_true fact85) (dec_true fact87) (dec_false fact89) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact95) (dec_false fact199) (dec_false fact98) (dec_false fact200) (dec_true fact101) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_false fact107) (dec_false fact109) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact113, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact213, fact215, fact218, fact219, fact223, fact224, fact225, fact227, fact228, fact232, fact233, fact237, fact238, fact239, fact240, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_true fact210) (dec_true fact211) (dec_false fact213) (dec_false fact215) (dec_false fact218) (dec_false fact219) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact227) (dec_true fact228) (dec_false fact232) (dec_false fact233) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact242, realises177⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact266, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact268, fact270, fact271, fact272, fact274, fact276, fact278, fact280, fact282, fact284, fact286, fact288, fact289, fact291, fact293, fact295, fact297, fact298, fact300, fact302, fact304, fact306, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact268) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact274) (dec_false fact276) (dec_false fact278) (dec_false fact280) (dec_false fact282) (dec_false fact284) (dec_false fact286) (dec_false fact288) (dec_true fact289) (dec_false fact291) (dec_false fact293) (dec_true fact295) (dec_false fact297) (dec_false fact298) (dec_false fact300) (dec_true fact302) (dec_false fact304) (dec_false fact306) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact310, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact267, fact311, fact312, fact313, fact273, fact275, fact277, fact279, fact281, fact283, fact285, fact287, fact314, fact290, fact292, fact294, fact296, fact315, fact299, fact301, fact303, fact305, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact267) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_true fact273) (dec_false fact275) (dec_false fact277) (dec_false fact279) (dec_false fact281) (dec_false fact283) (dec_false fact285) (dec_false fact287) (dec_true fact314) (dec_false fact290) (dec_false fact292) (dec_true fact294) (dec_false fact296) (dec_false fact315) (dec_false fact299) (dec_true fact301) (dec_false fact303) (dec_false fact305) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact309, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact339, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact363, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact387, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared00.fact326, Shared01.fact629, Shared00.fact322, Shared00.fact330, Shared01.fact630, Shared00.fact331, Shared01.fact624, Shared00.fact292, Shared00.fact327, Shared00.fact296, Shared00.fact295, Shared01.fact625, Shared01.fact619, Shared01.fact621, Shared01.fact622, Shared00.fact308, Shared00.fact325, Shared00.fact332, Shared00.fact320, Shared00.fact293, Shared01.fact633, Shared01.fact639, Shared01.fact615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared00.fact326) (dec_true Shared01.fact629) (dec_true Shared00.fact322) (dec_false Shared00.fact330) (dec_true Shared01.fact630) (dec_true Shared00.fact331) (dec_true Shared01.fact624) (dec_false Shared00.fact292) (dec_false Shared00.fact327) (dec_false Shared00.fact296) (dec_false Shared00.fact295) (dec_false Shared01.fact625) (dec_true Shared01.fact619) (dec_false Shared01.fact621) (dec_false Shared01.fact622) (dec_true Shared00.fact308) (dec_false Shared00.fact325) (dec_false Shared00.fact332) (dec_false Shared00.fact320) (dec_true Shared00.fact293) (dec_false Shared01.fact633) (dec_false Shared01.fact639) (dec_false Shared01.fact615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared01.fact643, realises192⟩
-- 00000000000111111000100: sum(nat-top-scott, product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness315 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact388, fact389, fact390, fact391, fact396, fact398, fact400, fact401, fact403, fact405, fact407, fact412, fact416, fact418, fact421, fact424, fact425, fact426, fact427, fact430, fact433, fact437, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises315 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  Core.mk_realises 1177600 (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact396) (dec_false fact398) (dec_false fact400) (dec_false fact401) (dec_false fact403) (dec_false fact405) (dec_false fact407) (dec_true fact412) (dec_true fact416) (dec_true fact418) (dec_true fact421) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact430) (dec_true fact433) (dec_false fact437) (dec_false fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact441, realises315⟩
-- 10000000000111111000100: product(cofinite-naturals, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness316 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact443, fact445, fact446, fact447, fact395, fact397, fact399, fact448, fact402, fact404, fact406, fact411, fact415, fact417, fact420, fact423, fact422, fact449, fact450, fact429, fact432, fact436, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises316 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  Core.mk_realises 1177601 (dec_true fact443) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact395) (dec_false fact397) (dec_false fact399) (dec_false fact448) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_true fact411) (dec_true fact415) (dec_true fact417) (dec_true fact420) (dec_true fact423) (dec_true fact422) (dec_false fact449) (dec_false fact450) (dec_false fact429) (dec_true fact432) (dec_false fact436) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact440, realises316⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact460, fact463, fact465, fact467, fact469, fact471, fact473, fact475, fact478, fact480, fact481, fact482, fact484, fact486, fact488, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact460) (dec_true fact463) (dec_false fact465) (dec_false fact467) (dec_true fact469) (dec_true fact471) (dec_true fact473) (dec_true fact475) (dec_true fact478) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact484) (dec_true fact486) (dec_false fact488) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact491, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact492, fact493, fact494, fact495, fact497, fact499, fact501, fact502, fact504, fact507, fact510, fact512, fact514, fact516, fact518, fact520, fact522, fact523, fact524, fact526, fact528, fact530, fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact497) (dec_false fact499) (dec_false fact501) (dec_false fact502) (dec_true fact504) (dec_true fact507) (dec_true fact510) (dec_true fact512) (dec_true fact514) (dec_true fact516) (dec_true fact518) (dec_true fact520) (dec_true fact522) (dec_false fact523) (dec_false fact524) (dec_false fact526) (dec_true fact528) (dec_false fact530) (dec_false fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact534, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact535, fact536, fact537, fact538, fact496, fact498, fact500, fact539, fact503, fact506, fact509, fact511, fact513, fact515, fact517, fact519, fact521, fact540, fact541, fact525, fact527, fact529, fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact496) (dec_false fact498) (dec_false fact500) (dec_true fact539) (dec_true fact503) (dec_true fact506) (dec_true fact509) (dec_true fact511) (dec_true fact513) (dec_true fact515) (dec_true fact517) (dec_true fact519) (dec_true fact521) (dec_false fact540) (dec_false fact541) (dec_false fact525) (dec_true fact527) (dec_false fact529) (dec_false fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact533, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact543, fact544, fact545, fact546, fact548, fact550, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact568, fact569, fact570, fact571, fact572, fact574, fact576, fact578, fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_true fact556) (dec_false fact558) (dec_false fact560) (dec_false fact562) (dec_false fact564) (dec_false fact566) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact574) (dec_false fact576) (dec_false fact578) (dec_true fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact583, realises510⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_true fact606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact607, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact609, fact612, fact613, fact614, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact624, fact626, fact628, fact630, fact632, fact634, fact635, fact636, fact637, fact638, fact639, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact609) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact624) (dec_true fact626) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact643, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact645, fact647, fact648, fact649, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact659, fact661, fact663, fact665, fact667, fact669, fact670, fact671, fact672, fact673, fact674, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact645) (dec_true fact647) (dec_false fact648) (dec_false fact649) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact659) (dec_true fact661) (dec_false fact663) (dec_false fact665) (dec_false fact667) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact678, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact679, fact680, fact682, fact684, fact685, fact688, fact689, fact691, fact693, fact695, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact705, fact707, fact709, fact711, fact713, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact679) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_true fact685) (dec_true fact688) (dec_true fact689) (dec_false fact691) (dec_false fact693) (dec_false fact695) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact705) (dec_false fact707) (dec_false fact709) (dec_false fact711) (dec_false fact713) (dec_true fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact715, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact644, fact646, fact681, fact683, fact650, fact687, fact686, fact690, fact692, fact694, fact696, fact658, fact660, fact662, fact664, fact666, fact668, fact704, fact706, fact708, fact710, fact712, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact644) (dec_true fact646) (dec_false fact681) (dec_false fact683) (dec_true fact650) (dec_true fact687) (dec_true fact686) (dec_false fact690) (dec_false fact692) (dec_false fact694) (dec_false fact696) (dec_false fact658) (dec_true fact660) (dec_false fact662) (dec_false fact664) (dec_false fact666) (dec_false fact668) (dec_false fact704) (dec_false fact706) (dec_false fact708) (dec_false fact710) (dec_false fact712) (dec_true fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact677, realises522⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact716, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact716) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact741, realises523⟩
-- 00000000101101000000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness537 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises537 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  Core.mk_realises 4205824 (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow537 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact765, realises537⟩
-- 00001110101101000000001: sum(discrete-reals, sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness538 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact767, fact769, fact771, fact773, fact775, fact777, fact779, fact781, fact783, fact785, fact787, fact789, fact790, fact792, fact794, fact796, fact797, fact799, fact800, fact801, fact803, fact804, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises538 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  Core.mk_realises 4205936 (dec_false fact767) (dec_false fact769) (dec_false fact771) (dec_false fact773) (dec_true fact775) (dec_true fact777) (dec_true fact779) (dec_false fact781) (dec_true fact783) (dec_false fact785) (dec_true fact787) (dec_true fact789) (dec_false fact790) (dec_true fact792) (dec_false fact794) (dec_false fact796) (dec_false fact797) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact803) (dec_false fact804) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow538 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact808, realises538⟩
-- 00000000001111000000001: sum(product(poset-two-zeros, unit-interval-scott), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness549 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises549 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  Core.mk_realises 4209664 (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow549 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact832, realises549⟩
-- 00000000101111000000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness550 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises550 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  Core.mk_realises 4209920 (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_false fact842) (dec_true fact843) (dec_true fact844) (dec_true fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow550 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact856, realises550⟩
-- 00001110101111000000001: sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness551 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact766, fact768, fact770, fact772, fact774, fact776, fact778, fact780, fact782, fact784, fact786, fact788, fact857, fact791, fact793, fact795, fact858, fact798, fact859, fact860, fact802, fact861, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises551 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  Core.mk_realises 4210032 (dec_false fact766) (dec_false fact768) (dec_false fact770) (dec_false fact772) (dec_true fact774) (dec_true fact776) (dec_true fact778) (dec_false fact780) (dec_true fact782) (dec_false fact784) (dec_true fact786) (dec_true fact788) (dec_true fact857) (dec_true fact791) (dec_false fact793) (dec_false fact795) (dec_false fact858) (dec_false fact798) (dec_false fact859) (dec_false fact860) (dec_false fact802) (dec_false fact861) (dec_true fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow551 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact807, realises551⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact885, realises589⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact542, fact886, fact887, fact888, fact547, fact549, fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact889, fact890, fact891, fact892, fact573, fact575, fact577, fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false fact542) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact547) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_true fact555) (dec_false fact557) (dec_false fact559) (dec_false fact561) (dec_false fact563) (dec_false fact565) (dec_false fact567) (dec_true fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact573) (dec_false fact575) (dec_false fact577) (dec_true fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact582, realises592⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact916, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact940, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact964, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact988, realises604⟩
-- 00000000100010010000001: open-extension(sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness606 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact989, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises606 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  Core.mk_realises 4231424 (dec_false fact989) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow606 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1013, realises606⟩
-- 00000000101101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness620 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises620 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  Core.mk_realises 4238592 (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_true fact1024) (dec_true fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow620 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1037, realises620⟩
-- 00001110101101010000001: sum(discrete-reals, sum(unit-interval-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness621 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1039, fact1041, fact1043, fact1045, fact1047, fact1049, fact1051, fact1053, fact1055, fact1057, fact1059, fact1061, fact1062, fact1064, fact1066, fact1068, fact1069, fact1071, fact1072, fact1073, fact1075, fact1076, fact1078⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises621 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  Core.mk_realises 4238704 (dec_false fact1039) (dec_false fact1041) (dec_false fact1043) (dec_false fact1045) (dec_true fact1047) (dec_true fact1049) (dec_true fact1051) (dec_false fact1053) (dec_true fact1055) (dec_false fact1057) (dec_true fact1059) (dec_true fact1061) (dec_false fact1062) (dec_true fact1064) (dec_false fact1066) (dec_true fact1068) (dec_false fact1069) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1075) (dec_false fact1076) (dec_true fact1078)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow621 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1080, realises621⟩
-- 00000000001111010000001: sum(unit-interval-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness632 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises632 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  Core.mk_realises 4242432 (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_true fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow632 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1104, realises632⟩
-- 00000000101111010000001: sum(unit-interval-scott, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness633 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises633 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  Core.mk_realises 4242688 (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_true fact1115) (dec_true fact1116) (dec_true fact1117) (dec_true fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow633 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1128, realises633⟩
-- 00001110101111010000001: sum(unit-interval-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness634 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1038, fact1040, fact1042, fact1044, fact1046, fact1048, fact1050, fact1052, fact1054, fact1056, fact1058, fact1060, fact1129, fact1063, fact1065, fact1067, fact1130, fact1070, fact1131, fact1132, fact1074, fact1133, fact1077⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises634 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  Core.mk_realises 4242800 (dec_false fact1038) (dec_false fact1040) (dec_false fact1042) (dec_false fact1044) (dec_true fact1046) (dec_true fact1048) (dec_true fact1050) (dec_false fact1052) (dec_true fact1054) (dec_false fact1056) (dec_true fact1058) (dec_true fact1060) (dec_true fact1129) (dec_true fact1063) (dec_false fact1065) (dec_true fact1067) (dec_false fact1130) (dec_false fact1070) (dec_false fact1131) (dec_false fact1132) (dec_false fact1074) (dec_false fact1133) (dec_true fact1077)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow634 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1079, realises634⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1157, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1158, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1158) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1182, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1183, fact1184, fact1185, fact1186, fact1187, fact1190, fact1191, fact1192, fact1194, fact1196, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1208, fact1210, fact1212, fact1213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1194) (dec_false fact1196) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1208) (dec_false fact1210) (dec_false fact1212) (dec_true fact1213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1214, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact608, fact611, fact1215, fact1216, fact615, fact1189, fact1188, fact1217, fact1193, fact1195, fact1197, fact623, fact625, fact627, fact629, fact631, fact633, fact1218, fact1219, fact1207, fact1209, fact1211, fact640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact608) (dec_false fact611) (dec_false fact1215) (dec_false fact1216) (dec_true fact615) (dec_true fact1189) (dec_true fact1188) (dec_false fact1217) (dec_false fact1193) (dec_false fact1195) (dec_false fact1197) (dec_false fact623) (dec_true fact625) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact633) (dec_false fact1218) (dec_false fact1219) (dec_true fact1207) (dec_false fact1209) (dec_false fact1211) (dec_true fact640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact642, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1220) (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1243, realises692⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1267, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1291, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_true fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1315, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared03.fact294, Shared03.fact284, Shared03.fact290, Shared03.fact297, Shared03.fact285, Shared03.fact298, Shared03.fact293, fact212, fact214, fact217, fact216, fact222, Shared03.fact275, fact221, fact226, Shared03.fact274, fact231, Shared03.fact299, fact236, Shared03.fact283, Shared03.fact289, Shared03.fact292, Shared03.fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared03.fact294) (dec_true Shared03.fact284) (dec_false Shared03.fact290) (dec_false Shared03.fact297) (dec_true Shared03.fact285) (dec_true Shared03.fact298) (dec_true Shared03.fact293) (dec_false fact212) (dec_false fact214) (dec_false fact217) (dec_false fact216) (dec_false fact222) (dec_true Shared03.fact275) (dec_false fact221) (dec_false fact226) (dec_true Shared03.fact274) (dec_false fact231) (dec_false Shared03.fact299) (dec_false fact236) (dec_true Shared03.fact283) (dec_false Shared03.fact289) (dec_false Shared03.fact292) (dec_true Shared03.fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared03.fact296, realises724⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1317, fact1319, fact1323, fact1326, fact1328, fact1331, fact1334, fact1336, fact1338, fact1340, fact1341, fact1343, fact1345, fact1347, fact1349, fact1351, fact1353, fact1357, fact1359, fact1361, fact1363, fact1365, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1317) (dec_false fact1319) (dec_false fact1323) (dec_false fact1326) (dec_false fact1328) (dec_false fact1331) (dec_false fact1334) (dec_false fact1336) (dec_true fact1338) (dec_false fact1340) (dec_false fact1341) (dec_true fact1343) (dec_true fact1345) (dec_true fact1347) (dec_false fact1349) (dec_false fact1351) (dec_false fact1353) (dec_false fact1357) (dec_false fact1359) (dec_false fact1361) (dec_true fact1363) (dec_false fact1365) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1369, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1316, fact1318, fact1322, fact1325, fact1327, fact1330, fact1333, fact1335, fact1337, fact1339, fact1370, fact1342, fact1344, fact1346, fact1348, fact1350, fact1352, fact1356, fact1358, fact1360, fact1362, fact1364, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1316) (dec_false fact1318) (dec_false fact1322) (dec_false fact1325) (dec_false fact1327) (dec_false fact1330) (dec_false fact1333) (dec_false fact1335) (dec_true fact1337) (dec_false fact1339) (dec_true fact1370) (dec_true fact1342) (dec_true fact1344) (dec_true fact1346) (dec_false fact1348) (dec_false fact1350) (dec_false fact1352) (dec_false fact1356) (dec_false fact1358) (dec_false fact1360) (dec_true fact1362) (dec_false fact1364) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1368, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1371, fact1372, fact1373, fact1374, fact1376, fact1378, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1376) (dec_false fact1378) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1398, realises802⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_false fact1420) (dec_true fact1421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1422, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435) (dec_true fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1446, realises808⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1447, fact1449, fact1451, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1468, fact1470, fact1471, fact1472, fact1473, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1447) (dec_false fact1449) (dec_false fact1451) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1468) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_true fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1475, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1499, realises847⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_false fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1523, realises873⟩
-- 10000000000111111000101: closed-extension(product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness878 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1524, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises878 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  Core.mk_realises 5371905 (dec_true fact1524) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_false fact1546) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow878 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1548, realises878⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact451, fact1448, fact1450, fact1452, fact1375, fact1377, fact1379, fact459, fact462, fact464, fact466, fact468, fact470, fact472, fact474, fact477, fact479, fact1467, fact1469, fact483, fact485, fact487, fact1396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact451) (dec_false fact1448) (dec_false fact1450) (dec_false fact1452) (dec_false fact1375) (dec_false fact1377) (dec_false fact1379) (dec_false fact459) (dec_true fact462) (dec_false fact464) (dec_false fact466) (dec_true fact468) (dec_true fact470) (dec_true fact472) (dec_true fact474) (dec_true fact477) (dec_true fact479) (dec_false fact1467) (dec_false fact1469) (dec_false fact483) (dec_true fact485) (dec_false fact487) (dec_true fact1396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact490, realises879⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_false fact1570) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1572, realises882⟩
-- 10000001111111111000101: omega-one-two-copies-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness883 : (TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := ⟨fact442, fact444, fact1321, fact1324, fact392, fact1329, fact1332, fact408, fact461, fact505, fact508, fact410, fact414, fact409, fact419, fact476, fact413, fact1355, fact1320, fact428, fact431, fact435, fact579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises883 : Core.studyRow (TopologyByExample.OmegaOneTwoCopiesAlexSpace) = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  Core.mk_realises 5373825 (dec_true fact442) (dec_false fact444) (dec_false fact1321) (dec_false fact1324) (dec_false fact392) (dec_false fact1329) (dec_false fact1332) (dec_true fact408) (dec_true fact461) (dec_true fact505) (dec_true fact508) (dec_true fact410) (dec_true fact414) (dec_true fact409) (dec_true fact419) (dec_true fact476) (dec_true fact413) (dec_false fact1355) (dec_false fact1320) (dec_false fact428) (dec_true fact431) (dec_false fact435) (dec_true fact579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow883 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneTwoCopiesAlexSpace), inferInstance, fact434, realises883⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1574, fact1582, fact1583, fact1584, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1600, fact1603, fact1606, fact1608, fact1613, fact1616, fact1617, fact1618, fact1622, fact1623, fact1624, fact1625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false fact1574) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1600) (dec_false fact1603) (dec_true fact1606) (dec_false fact1608) (dec_true fact1613) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1629, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1655, fact1660, fact1661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_true fact1649) (dec_true fact1655) (dec_true fact1660) (dec_false fact1661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1662, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1664, fact1667, fact1669, fact1671, fact1673, fact1676, fact1679, fact1681, fact1688, fact1690, fact1693, fact1695, fact1696, fact1698, fact1700, fact1702, fact1705, fact1707, fact1710, fact1712, fact1714, fact1716, fact1720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1664) (dec_false fact1667) (dec_false fact1669) (dec_false fact1671) (dec_false fact1673) (dec_false fact1676) (dec_false fact1679) (dec_false fact1681) (dec_false fact1688) (dec_false fact1690) (dec_false fact1693) (dec_true fact1695) (dec_false fact1696) (dec_true fact1698) (dec_false fact1700) (dec_true fact1702) (dec_false fact1705) (dec_false fact1707) (dec_false fact1710) (dec_true fact1712) (dec_true fact1714) (dec_true fact1716) (dec_true fact1720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1722, realises1126⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
