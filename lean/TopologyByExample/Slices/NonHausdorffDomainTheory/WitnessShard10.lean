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
public import TopologyByExample.Spaces.Telophase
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private noncomputable abbrev sp1 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp2 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp6 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp7 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp8 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp9 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp10 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp11 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp12 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp20 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp21 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp22 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp23 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp25 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp27 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp29 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp30 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp31 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp34 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp35 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp36 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp37 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp38 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp39 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp40 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp42 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp43 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp45 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp46 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp47 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp48 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := (CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp53 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp54 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp55 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp56 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp58 := (OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp59 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp60 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp63 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp65 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp66 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp40) :=
  propLogic61 _ _ _ Shared01.fact209 Shared01.fact688 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact1 : ¬(T1Space (sp40)) :=
  propLogic56 _ _ _ Shared01.fact692 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic56 _ _ _ Shared01.fact679 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T2Space (sp40)) :=
  propLogic54 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic56 _ _ _ Shared01.fact672 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic56 _ _ _ Shared01.fact695 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic56 _ _ _ Shared01.fact686 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic54 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace (sp40) :=
  propLogic61 _ _ _ Shared01.fact194 Shared01.fact658 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic56 _ _ _ Shared01.fact654 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact18 : ¬(Finite (sp40)) :=
  propLogic54 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(Countable (sp40)) :=
  propLogic56 _ _ _ Shared01.fact670 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp40)) :=
  propLogic54 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp40)) :=
  propLogic54 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact22 : ¬(BaireSpace (sp40)) :=
  propLogic54 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact23 : T0Space (sp40) :=
  propLogic61 _ _ _ Shared01.fact212 Shared01.fact690 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact209 Shared03.fact544 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact25 : ¬(T1Space (sp37)) :=
  propLogic64 _ _ _ Shared03.fact547 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact539 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact27 : ¬(T2Space (sp37)) :=
  propLogic65 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact202 Shared03.fact534 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact542 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic65 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact36 : CompactSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact194 Shared03.fact521 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact519 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact42 : ¬(Finite (sp37)) :=
  propLogic65 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact43 : ¬(Countable (sp37)) :=
  propLogic64 _ _ _ Shared03.fact532 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp37)) :=
  propLogic65 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp37)) :=
  propLogic65 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(BaireSpace (sp37)) :=
  propLogic65 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : T0Space (sp37) :=
  propLogic66 _ _ _ Shared01.fact212 Shared03.fact546 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp43) :=
  propLogic66 _ _ _ Shared01.fact209 Shared01.fact526 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact49 : T1Space (sp43) :=
  propLogic66 _ _ _ Shared01.fact201 Shared01.fact529 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic64 _ _ _ Shared01.fact516 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact51 : ¬(T2Space (sp43)) :=
  propLogic65 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact52 : TopologyByExample.DSpace (sp43) :=
  propLogic66 _ _ _ Shared01.fact202 Shared01.fact512 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic64 _ _ _ Shared01.fact531 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic64 _ _ _ Shared01.fact524 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic65 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact60 : CompactSpace (sp43) :=
  propLogic66 _ _ _ Shared01.fact194 Shared01.fact502 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact61 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact62 : ¬(PrespectralSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic64 _ _ _ Shared01.fact500 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact66 : ¬(Finite (sp43)) :=
  propLogic65 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact67 : ¬(Countable (sp43)) :=
  propLogic64 _ _ _ Shared01.fact509 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact68 : ¬(FirstCountableTopology (sp43)) :=
  propLogic65 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact69 : ¬(SecondCountableTopology (sp43)) :=
  propLogic65 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : ¬(BaireSpace (sp43)) :=
  propLogic65 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T0Space (sp43) :=
  propLogic66 _ _ _ Shared01.fact212 Shared01.fact528 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact73 : ¬(T1Space (sp27)) :=
  propLogic65 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty (OnePoint ℚ) := by
  have h151 : Nonempty (OnePoint ℚ) := inferInstance
  exact h151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition75 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h153 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h153
private theorem fact76 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h152 : Nonempty (OnePoint ℚ) := condition74
  have _h154 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic46 _ _ _ Shared02.fact19 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic64 _ _ _ fact76 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact78 : ¬(T2Space (sp56)) :=
  have _h159 : Nonempty (OnePoint ℚ) := condition74
  have _h160 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact24 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact79 : ¬(T2Space (sp27)) :=
  propLogic64 _ _ _ fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact80 : TopologyByExample.DSpace (sp56) :=
  propLogic41 _ _ _ Shared01.fact202 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact81 : TopologyByExample.DSpace (sp27) :=
  propLogic66 _ _ _ Shared03.fact576 fact80 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact82 : TopologyByExample.SoberSpace (sp56) :=
  propLogic41 _ _ _ Shared01.fact199 Shared02.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact83 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact84 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic66 _ _ _ Shared03.fact564 fact83 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact85 : TopologyByExample.SoberSpace (sp27) :=
  propLogic66 _ _ _ Shared03.fact563 fact82 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact86 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h177 : Nonempty (OnePoint ℚ) := condition74
  have _h178 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact3 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic64 _ _ _ fact86 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h183 : Nonempty (OnePoint ℚ) := condition74
  have _h184 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic42 _ _ _ _ _ Shared02.fact21 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact89 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic64 _ _ _ fact88 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h189 : Nonempty (OnePoint ℚ) := condition74
  have _h190 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact5 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic64 _ _ _ fact90 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h195 : Nonempty (OnePoint ℚ) := condition74
  have _h196 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact4 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact94 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h201 : Nonempty (OnePoint ℚ) := condition74
  have _h202 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic43 _ _ _ Shared01.fact200 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact95 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic64 _ _ _ fact94 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact96 : CompactSpace (sp56) :=
  propLogic41 _ _ _ Shared01.fact194 Shared02.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact97 : CompactSpace (sp27) :=
  propLogic66 _ _ _ Shared03.fact569 fact96 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact98 : ¬(LocallyCompactSpace (sp56)) :=
  have _h211 : Nonempty (OnePoint ℚ) := condition74
  have _h212 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic47 _ _ _ Shared01.fact195 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact99 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic64 _ _ _ fact98 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact100 : ¬(PrespectralSpace (sp56)) :=
  have _h217 : Nonempty (OnePoint ℚ) := condition74
  have _h218 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic43 _ _ _ Shared01.fact196 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact101 : ¬(PrespectralSpace (sp27)) :=
  propLogic64 _ _ _ fact100 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact102 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h223 : Nonempty (OnePoint ℚ) := condition74
  have _h224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic40 _ _ _ _ _ Shared02.fact11 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact103 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic64 _ _ _ fact102 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact104 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h229 : Nonempty (OnePoint ℚ) := condition74
  have _h230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact20 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact105 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic64 _ _ _ fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact106 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h235 : Nonempty (OnePoint ℚ) := condition74
  have _h236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact1 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact107 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic64 _ _ _ fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact108 : ¬(Finite (sp56)) :=
  have _h241 : Nonempty (OnePoint ℚ) := condition74
  have _h242 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact16 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact109 : ¬(Finite (sp27)) :=
  propLogic64 _ _ _ fact108 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact110 : ¬(Countable (sp56)) :=
  have _h247 : Nonempty (OnePoint ℚ) := condition74
  have _h248 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact14 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact111 : ¬(Countable (sp27)) :=
  propLogic64 _ _ _ fact110 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact112 : ¬(FirstCountableTopology (sp56)) :=
  have _h253 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic29 _ _ Shared01.fact177 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact113 : ¬(FirstCountableTopology (sp27)) :=
  propLogic64 _ _ _ fact112 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact114 : ¬(SecondCountableTopology (sp56)) :=
  have _h258 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic29 _ _ Shared01.fact180 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact115 : ¬(SecondCountableTopology (sp27)) :=
  propLogic64 _ _ _ fact114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact116 : ¬(BaireSpace (sp56)) :=
  have _h263 : Nonempty (OnePoint ℚ) := condition74
  have _h264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic39 _ _ _ _ _ _ _ Shared01.fact193 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact117 : ¬(BaireSpace (sp27)) :=
  propLogic64 _ _ _ fact116 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact118 : T0Space (sp56) :=
  propLogic41 _ _ _ Shared01.fact212 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact119 : T0Space (sp27) :=
  propLogic66 _ _ _ Shared03.fact575 fact118 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp56)))
private theorem fact120 : TopologyByExample.TDSpace (sp56) :=
  propLogic41 _ _ _ Shared01.fact209 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact121 : TopologyByExample.TDSpace (sp32) :=
  propLogic36 _ _ fact120 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp56) := by
  have h277 : Nonempty (OnePoint ℚ) := condition74
  let : Nonempty (OnePoint ℚ) := h277
  have h278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h278
  have h276 : Nonempty (sp56) := inferInstance
  exact h276
private theorem fact123 : ¬(T1Space (sp32)) :=
  have _h279 : Nonempty (sp56) := condition122
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h282 : Nonempty (sp56) := condition122
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact125 : ¬(T2Space (sp32)) :=
  have _h285 : Nonempty (sp56) := condition122
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact126 : TopologyByExample.DSpace (sp32) :=
  propLogic36 _ _ fact80 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact127 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic36 _ _ fact83 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact128 : TopologyByExample.SoberSpace (sp32) :=
  propLogic36 _ _ fact82 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic34 _ _ fact86 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic34 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic34 _ _ fact90 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic34 _ _ fact92 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic34 _ _ fact94 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact134 : CompactSpace (sp32) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact135 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic34 _ _ fact98 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact136 : ¬(PrespectralSpace (sp32)) :=
  propLogic34 _ _ fact100 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic34 _ _ fact102 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic34 _ _ fact104 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h314 : Nonempty (sp56) := condition122
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact140 : ¬(Finite (sp32)) :=
  propLogic34 _ _ fact108 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact141 : ¬(Countable (sp32)) :=
  propLogic34 _ _ fact110 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact142 : ¬(FirstCountableTopology (sp32)) :=
  propLogic34 _ _ fact112 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact143 : ¬(SecondCountableTopology (sp32)) :=
  propLogic34 _ _ fact114 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact144 : ¬(BaireSpace (sp32)) :=
  propLogic34 _ _ fact116 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact145 : T0Space (sp32) :=
  propLogic36 _ _ fact118 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact146 : T1Space (sp56) :=
  propLogic41 _ _ _ Shared01.fact201 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact147 : TopologyByExample.TDSpace (sp25) :=
  propLogic63 _ _ _ Shared00.fact270 Shared02.fact1031 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact148 : TopologyByExample.TDSpace (sp19) :=
  propLogic66 _ _ _ Shared02.fact437 fact147 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact149 : T1Space (sp25) :=
  propLogic63 _ _ _ Shared00.fact260 Shared02.fact999 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact150 : T1Space (sp19) :=
  propLogic66 _ _ _ Shared02.fact440 fact149 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic43 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic64 _ _ _ fact151 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact153 : ¬(T2Space (sp25)) :=
  propLogic38 _ _ _ Shared00.fact159 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : ¬(T2Space (sp19)) :=
  propLogic64 _ _ _ fact153 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact155 : TopologyByExample.DSpace (sp25) :=
  propLogic63 _ _ _ Shared00.fact261 Shared02.fact1019 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : TopologyByExample.DSpace (sp19) :=
  propLogic66 _ _ _ Shared02.fact428 fact155 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact157 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic63 _ _ _ Shared00.fact274 Shared02.fact1014 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic66 _ _ _ Shared02.fact441 fact157 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1036 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic64 _ _ _ fact159 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact161 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic65 _ _ _ Shared02.fact402 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact162 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic65 _ _ _ Shared02.fact434 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact163 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic65 _ _ _ Shared02.fact409 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact164 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic65 _ _ _ Shared02.fact418 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact165 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1015 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic64 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact167 : ¬(CompactSpace (sp19)) :=
  propLogic65 _ _ _ Shared02.fact422 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact168 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1004 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic64 _ _ _ fact168 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact170 : ¬(PrespectralSpace (sp19)) :=
  propLogic65 _ _ _ Shared02.fact423 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact171 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic63 _ _ _ Shared00.fact250 Shared01.fact238 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic66 _ _ _ Shared02.fact421 fact171 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact173 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic65 _ _ _ Shared02.fact432 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact174 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic65 _ _ _ Shared02.fact442 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact175 : ¬(Finite (sp19)) :=
  propLogic65 _ _ _ Shared02.fact430 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact176 : ¬(Countable (sp19)) :=
  propLogic65 _ _ _ Shared02.fact426 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact177 : ¬(FirstCountableTopology (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1026 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact178 : ¬(FirstCountableTopology (sp19)) :=
  propLogic64 _ _ _ fact177 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact179 : ¬(SecondCountableTopology (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1034 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact180 : ¬(SecondCountableTopology (sp19)) :=
  propLogic64 _ _ _ fact179 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact181 : ¬(BaireSpace (sp25)) :=
  propLogic38 _ _ _ Shared01.fact233 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact182 : ¬(BaireSpace (sp19)) :=
  propLogic64 _ _ _ fact181 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact183 : T0Space (sp25) :=
  propLogic63 _ _ _ Shared00.fact272 Shared02.fact1039 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact184 : T0Space (sp19) :=
  propLogic66 _ _ _ Shared02.fact439 fact183 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact185 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact437 Shared01.fact209 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact186 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact440 Shared01.fact201 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact187 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic110 _ _ _ _ _ _ _ _ _ _ Shared01.fact189 Shared01.fact795 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact188 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact420 fact187 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact189 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact190 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact428 Shared01.fact202 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact191 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ Shared01.fact189 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact192 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact441 fact191 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact193 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact436 Shared01.fact199 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact194 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact196 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact197 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact198 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact199 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic54 _ _ _ Shared02.fact422 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact200 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact201 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact202 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic24 _ _ _ _ _ _ _ _ _ _ Shared01.fact189 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact203 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact421 fact202 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact205 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact206 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact207 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic54 _ _ _ Shared02.fact426 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact208 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact209 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact210 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact211 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared02.fact439 Shared01.fact212 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact212 : TopologyByExample.TDSpace (sp52) :=
  propLogic63 _ _ _ Shared01.fact209 Shared03.fact445 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact213 : ¬(T1Space (sp52)) :=
  propLogic38 _ _ _ Shared03.fact448 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact436 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact215 : ¬(T2Space (sp52)) :=
  propLogic38 _ _ _ Shared03.fact450 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact216 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact427 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact217 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact435 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact218 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact443 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact219 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic43 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact220 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact429 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact221 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic43 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact222 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic43 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact223 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic43 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact224 : CompactSpace (sp52) :=
  propLogic63 _ _ _ Shared01.fact194 Shared03.fact416 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact225 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic43 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact226 : ¬(PrespectralSpace (sp52)) :=
  propLogic43 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact227 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic63 _ _ _ fact202 Shared02.fact72 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact228 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact458 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact230 : ¬(Finite (sp52)) :=
  propLogic38 _ _ _ Shared03.fact430 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact231 : ¬(Countable (sp52)) :=
  propLogic38 _ _ _ Shared03.fact425 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact232 : ¬(FirstCountableTopology (sp52)) :=
  propLogic43 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact233 : ¬(SecondCountableTopology (sp52)) :=
  propLogic38 _ _ _ Shared03.fact441 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact234 : ¬(BaireSpace (sp52)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact235 : T0Space (sp52) :=
  propLogic63 _ _ _ Shared01.fact212 Shared03.fact434 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact236 : TopologyByExample.TDSpace (sp67) :=
  propLogic61 _ _ _ Shared01.fact209 Shared03.fact543 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact237 : T1Space (sp67) :=
  propLogic61 _ _ _ Shared01.fact201 Shared03.fact528 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact238 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic56 _ _ _ Shared03.fact538 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact239 : ¬(T2Space (sp67)) :=
  propLogic56 _ _ _ Shared03.fact548 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact240 : TopologyByExample.DSpace (sp67) :=
  propLogic61 _ _ _ Shared01.fact202 Shared03.fact533 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic56 _ _ _ Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact242 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic56 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact243 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic56 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact244 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic56 _ _ _ Shared03.fact584 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact245 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic56 _ _ _ Shared03.fact558 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact246 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic56 _ _ _ Shared03.fact557 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact247 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic54 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact248 : CompactSpace (sp67) :=
  propLogic61 _ _ _ Shared01.fact194 Shared03.fact520 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact249 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic54 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact250 : ¬(PrespectralSpace (sp67)) :=
  propLogic54 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact251 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic61 _ _ _ fact202 Shared02.fact361 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact252 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic54 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic56 _ _ _ Shared03.fact552 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact254 : ¬(Finite (sp67)) :=
  propLogic56 _ _ _ Shared03.fact579 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact255 : ¬(Countable (sp67)) :=
  propLogic56 _ _ _ Shared03.fact531 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact256 : ¬(FirstCountableTopology (sp67)) :=
  propLogic56 _ _ _ Shared03.fact535 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact257 : ¬(SecondCountableTopology (sp67)) :=
  propLogic56 _ _ _ Shared03.fact578 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact258 : ¬(BaireSpace (sp67)) :=
  propLogic54 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact259 : T0Space (sp67) :=
  propLogic61 _ _ _ Shared01.fact212 Shared03.fact545 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact260 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic54 _ _ _ Shared03.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact261 : ¬(T1Space (sp61)) :=
  propLogic54 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact262 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic54 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact263 : ¬(T2Space (sp61)) :=
  propLogic56 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact264 : TopologyByExample.DSpace (sp61) :=
  propLogic61 _ _ _ Shared03.fact576 Shared01.fact202 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact265 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic61 _ _ _ Shared03.fact564 fact191 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact266 : TopologyByExample.SoberSpace (sp61) :=
  propLogic61 _ _ _ Shared03.fact563 Shared01.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic56 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact268 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact269 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact270 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact271 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact272 : CompactSpace (sp61) :=
  propLogic61 _ _ _ Shared03.fact569 Shared01.fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact273 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact274 : ¬(PrespectralSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact275 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic61 _ _ _ Shared03.fact747 fact202 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact276 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact277 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact278 : ¬(Finite (sp61)) :=
  propLogic56 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact279 : ¬(Countable (sp61)) :=
  propLogic54 _ _ _ Shared03.fact748 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact280 : ¬(FirstCountableTopology (sp61)) :=
  propLogic56 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact281 : ¬(SecondCountableTopology (sp61)) :=
  propLogic56 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact282 : ¬(BaireSpace (sp61)) :=
  propLogic56 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact283 : T0Space (sp61) :=
  propLogic61 _ _ _ Shared03.fact575 Shared01.fact212 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact284 : TopologyByExample.TDSpace (sp36) :=
  propLogic66 _ _ _ Shared01.fact209 Shared03.fact506 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact285 : ¬(T1Space (sp36)) :=
  propLogic64 _ _ _ Shared03.fact509 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact286 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact498 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact287 : ¬(T2Space (sp36)) :=
  propLogic65 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact288 : TopologyByExample.DSpace (sp36) :=
  propLogic66 _ _ _ Shared01.fact202 Shared03.fact489 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact289 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact512 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact290 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact505 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact291 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic65 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact292 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact293 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact294 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact295 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact296 : CompactSpace (sp36) :=
  propLogic66 _ _ _ Shared01.fact194 Shared03.fact481 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact297 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact298 : ¬(PrespectralSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact299 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact479 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact300 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact301 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact302 : ¬(Finite (sp36)) :=
  propLogic65 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact303 : Countable (sp36) :=
  propLogic66 _ _ _ Shared01.fact179 Shared03.fact488 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact304 : ¬(FirstCountableTopology (sp36)) :=
  propLogic65 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact305 : ¬(SecondCountableTopology (sp36)) :=
  propLogic65 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact306 : ¬(BaireSpace (sp36)) :=
  propLogic65 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact307 : T0Space (sp36) :=
  propLogic66 _ _ _ Shared01.fact212 Shared03.fact508 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact308 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact309 : ¬(T1Space (sp26)) :=
  propLogic65 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact310 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact311 : ¬(T2Space (sp26)) :=
  propLogic65 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact312 : TopologyByExample.DSpace (sp54) :=
  propLogic41 _ _ _ Shared01.fact202 Shared03.fact311 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact313 : TopologyByExample.DSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact632 fact312 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact314 : TopologyByExample.SoberSpace (sp54) :=
  propLogic41 _ _ _ Shared01.fact199 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact315 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact316 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact634 fact315 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact317 : TopologyByExample.SoberSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact633 fact314 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact318 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic65 _ _ _ Shared03.fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h677 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h677
private theorem fact320 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h676 : Nonempty (OnePoint ℚ) := condition74
  have _h678 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic44 _ _ _ _ _ Shared01.fact210 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic64 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h683 : Nonempty (OnePoint ℚ) := condition74
  have _h684 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ Shared01.fact182 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact323 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic64 _ _ _ fact322 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact324 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h689 : Nonempty (OnePoint ℚ) := condition74
  have _h690 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ Shared01.fact181 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact325 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic64 _ _ _ fact324 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact326 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  have _h695 : Nonempty (OnePoint ℚ) := condition74
  have _h696 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ Shared01.fact200 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact327 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic64 _ _ _ fact326 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact328 : CompactSpace (sp54) :=
  propLogic41 _ _ _ Shared01.fact194 Shared03.fact306 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact329 : CompactSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact645 fact328 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact330 : ¬(LocallyCompactSpace (sp54)) :=
  have _h705 : Nonempty (OnePoint ℚ) := condition74
  have _h706 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic47 _ _ _ Shared01.fact195 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact331 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic64 _ _ _ fact330 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact332 : ¬(PrespectralSpace (sp54)) :=
  have _h711 : Nonempty (OnePoint ℚ) := condition74
  have _h712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ Shared01.fact196 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact333 : ¬(PrespectralSpace (sp26)) :=
  propLogic64 _ _ _ fact332 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact334 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h717 : Nonempty (OnePoint ℚ) := condition74
  have _h718 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic40 _ _ _ _ _ Shared03.fact305 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact335 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic64 _ _ _ fact334 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h723 : Nonempty (OnePoint ℚ) := condition74
  have _h724 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact315 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic64 _ _ _ fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact339 : ¬(Finite (sp26)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact340 : Countable (sp54) :=
  propLogic41 _ _ _ Shared01.fact179 Shared03.fact310 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact341 : Countable (sp26) :=
  propLogic66 _ _ _ Shared03.fact656 fact340 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact342 : ¬(FirstCountableTopology (sp54)) :=
  have _h737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic29 _ _ Shared01.fact177 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact343 : ¬(FirstCountableTopology (sp26)) :=
  propLogic64 _ _ _ fact342 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact344 : ¬(SecondCountableTopology (sp54)) :=
  have _h742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic29 _ _ Shared01.fact180 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact345 : ¬(SecondCountableTopology (sp26)) :=
  propLogic64 _ _ _ fact344 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact346 : ¬(BaireSpace (sp54)) :=
  have _h747 : Nonempty (OnePoint ℚ) := condition74
  have _h748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic39 _ _ _ _ _ _ _ Shared01.fact193 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : ¬(BaireSpace (sp26)) :=
  propLogic64 _ _ _ fact346 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact348 : T0Space (sp54) :=
  propLogic41 _ _ _ Shared01.fact212 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact349 : T0Space (sp26) :=
  propLogic66 _ _ _ Shared03.fact619 fact348 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact350 : TopologyByExample.TDSpace (sp54) :=
  propLogic41 _ _ _ Shared01.fact209 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact351 : ¬(T1Space (sp54)) :=
  have _h758 : Nonempty (OnePoint ℚ) := condition74
  have _h759 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact320 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact352 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h762 : Nonempty (OnePoint ℚ) := condition74
  have _h763 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic46 _ _ _ Shared03.fact314 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact353 : ¬(T2Space (sp54)) :=
  have _h766 : Nonempty (OnePoint ℚ) := condition74
  have _h767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact321 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact354 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h770 : Nonempty (OnePoint ℚ) := condition74
  have _h771 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ Shared01.fact178 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact355 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h774 : Nonempty (OnePoint ℚ) := condition74
  have _h775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact324 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact356 : ¬(Finite (sp54)) :=
  have _h778 : Nonempty (OnePoint ℚ) := condition74
  have _h779 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact312 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact357 : TopologyByExample.TDSpace (sp58) :=
  propLogic63 _ _ _ Shared01.fact209 Shared03.fact723 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact358 : T1Space (sp58) :=
  propLogic63 _ _ _ Shared01.fact201 Shared03.fact707 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact359 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic38 _ _ _ Shared02.fact1121 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact360 : ¬(T2Space (sp58)) :=
  propLogic43 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact361 : TopologyByExample.DSpace (sp58) :=
  propLogic63 _ _ _ Shared01.fact202 Shared03.fact708 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact362 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic63 _ _ _ fact191 Shared02.fact1128 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact363 : TopologyByExample.SoberSpace (sp58) :=
  propLogic63 _ _ _ Shared01.fact199 Shared02.fact1124 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact364 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic43 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact365 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact366 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact367 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact368 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact369 : CompactSpace (sp58) :=
  propLogic63 _ _ _ Shared01.fact194 Shared03.fact690 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact370 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact371 : ¬(PrespectralSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact372 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact688 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact374 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact375 : ¬(Finite (sp58)) :=
  propLogic43 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact376 : Countable (sp58) :=
  propLogic63 _ _ _ Shared01.fact179 Shared03.fact704 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact377 : ¬(FirstCountableTopology (sp58)) :=
  propLogic43 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact378 : ¬(SecondCountableTopology (sp58)) :=
  propLogic43 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact379 : ¬(BaireSpace (sp58)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact380 : T0Space (sp58) :=
  propLogic63 _ _ _ Shared01.fact212 Shared03.fact726 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact381 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1002 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact382 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1032 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact383 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1006 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact384 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1005 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact385 : ¬(CompactSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1021 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact386 : ¬(PrespectralSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1010 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1029 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact388 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic38 _ _ _ Shared00.fact161 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact389 : ¬(Finite (sp25)) :=
  propLogic38 _ _ _ Shared02.fact1022 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact390 : Countable (sp25) :=
  propLogic63 _ _ _ Shared00.fact259 Shared02.fact1017 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact391 : TopologyByExample.TDSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact773 Shared00.fact270 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp65)))
private theorem fact392 : T1Space (sp63) :=
  propLogic61 _ _ _ Shared01.fact197 Shared00.fact260 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp65)))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic56 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact394 : ¬(T2Space (sp63)) :=
  propLogic56 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp65)))
private theorem fact395 : TopologyByExample.DSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact766 Shared00.fact261 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact396 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact798 Shared00.fact274 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp65)))
private theorem fact397 : TopologyByExample.SoberSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact771 Shared00.fact269 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp65)))
private theorem fact398 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic0 _ _ Shared00.fact265 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp65)))
private theorem fact399 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic56 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp65)))
private theorem fact400 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic11 _ _ _ Shared00.fact270 fact398 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact401 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic56 _ _ _ fact400 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp65)))
private theorem fact402 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic6 _ _ _ Shared00.fact259 Shared00.fact268 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp65)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact405 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic56 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp65)))
private theorem fact406 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact13 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact407 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic73 _ _ _ _ _ _ _ _ _ _ fact406 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact408 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic10 _ _ _ Shared00.fact269 fact407 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp65)))
private theorem fact409 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic56 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp65)))
private theorem fact410 : ¬(CompactSpace (sp63)) :=
  propLogic54 _ _ _ Shared01.fact206 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp65)))
private theorem fact411 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic56 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp65)))
private theorem fact412 : ¬(PrespectralSpace (sp65)) :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact413 : ¬(PrespectralSpace (sp63)) :=
  propLogic56 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp65)))
private theorem fact414 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact787 Shared00.fact250 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp65)))
private theorem fact415 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact13 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact415 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact417 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic29 _ _ fact416 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic56 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp65)))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic56 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp65)))
private theorem fact420 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic14 _ _ _ Shared03.fact12 Shared03.fact5 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact421 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact422 : ¬(Finite (sp65)) :=
  propLogic74 _ _ fact421 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact423 : ¬(Finite (sp63)) :=
  propLogic56 _ _ _ fact422 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp65)))
private theorem fact424 : Countable (sp63) :=
  propLogic61 _ _ _ Shared01.fact186 Shared00.fact259 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp65)))
private theorem fact425 : ¬(FirstCountableTopology (sp63)) :=
  propLogic56 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp65)))
private theorem fact426 : ¬(SecondCountableTopology (sp63)) :=
  propLogic56 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp65)))
private theorem fact427 : ¬(BaireSpace (sp63)) :=
  propLogic54 _ _ _ Shared01.fact192 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp65)))
private theorem fact428 : T0Space (sp63) :=
  propLogic61 _ _ _ Shared01.fact211 Shared00.fact272 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp65)))
private theorem fact429 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact773 Shared01.fact209 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact430 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact197 Shared01.fact201 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact431 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact786 fact187 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact432 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact433 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact766 Shared01.fact202 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact434 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact798 fact191 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact435 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact771 Shared01.fact199 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact436 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact438 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact439 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact440 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact441 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic54 _ _ _ Shared01.fact206 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact442 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact443 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact444 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact787 fact202 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact446 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact447 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact205 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact448 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact186 Shared01.fact179 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact449 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact450 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact451 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic56 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact452 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic61 _ _ _ Shared01.fact211 Shared01.fact212 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact453 : TopologyByExample.TDSpace (sp60) :=
  propLogic63 _ _ _ Shared01.fact209 Shared02.fact535 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact454 : ¬(T1Space (sp60)) :=
  propLogic38 _ _ _ Shared02.fact538 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic38 _ _ _ Shared01.fact678 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact456 : ¬(T2Space (sp60)) :=
  propLogic38 _ _ _ Shared01.fact693 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact457 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic38 _ _ _ Shared02.fact519 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact458 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic38 _ _ _ Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact459 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic38 _ _ _ Shared02.fact533 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact460 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic43 _ _ _ Shared01.fact178 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic43 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic43 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact463 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic43 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic43 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact465 : CompactSpace (sp60) :=
  propLogic63 _ _ _ Shared01.fact194 Shared02.fact510 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact466 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic43 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact467 : ¬(PrespectralSpace (sp60)) :=
  propLogic43 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact468 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic63 _ _ _ fact202 Shared02.fact982 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact469 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact470 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic38 _ _ _ Shared01.fact759 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : ¬(Finite (sp60)) :=
  propLogic38 _ _ _ Shared01.fact677 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact472 : Countable (sp60) :=
  propLogic63 _ _ _ Shared01.fact179 Shared02.fact528 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact473 : ¬(FirstCountableTopology (sp60)) :=
  propLogic43 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : ¬(SecondCountableTopology (sp60)) :=
  propLogic43 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact475 : ¬(BaireSpace (sp60)) :=
  propLogic38 _ _ _ Shared02.fact505 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : T0Space (sp60) :=
  propLogic63 _ _ _ Shared01.fact212 Shared02.fact531 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact477 : TopologyByExample.TDSpace (sp66) :=
  propLogic61 _ _ _ Shared01.fact209 Shared03.fact501 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact478 : TopologyByExample.TDSpace (sp51) :=
  propLogic36 _ _ fact477 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition479 : Nonempty (sp66) := by
  have h1027 : Nonempty (OnePoint ℚ) := condition74
  let : Nonempty (OnePoint ℚ) := h1027
  have h1026 : Nonempty (sp66) := inferInstance
  exact h1026
private theorem fact480 : ¬(T1Space (sp51)) :=
  have _h1028 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1031 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact482 : ¬(T2Space (sp51)) :=
  have _h1034 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact483 : TopologyByExample.DSpace (sp66) :=
  propLogic61 _ _ _ Shared01.fact202 Shared03.fact467 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact484 : TopologyByExample.DSpace (sp51) :=
  propLogic36 _ _ fact483 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact485 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact468 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact486 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic34 _ _ fact485 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact487 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact469 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact488 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic34 _ _ fact487 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact489 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic56 _ _ _ Shared03.fact463 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact490 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic34 _ _ fact489 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact491 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact502 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic34 _ _ fact491 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact471 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact494 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic34 _ _ fact493 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact495 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact470 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic34 _ _ fact495 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic54 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact498 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic34 _ _ fact497 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact499 : CompactSpace (sp51) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact500 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic54 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact501 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic34 _ _ fact500 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact502 : ¬(PrespectralSpace (sp66)) :=
  propLogic54 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact503 : ¬(PrespectralSpace (sp51)) :=
  propLogic34 _ _ fact502 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact504 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic61 _ _ _ fact202 Shared01.fact91 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact505 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic36 _ _ fact504 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic54 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic34 _ _ fact506 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1087 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact509 : ¬(Finite (sp66)) :=
  propLogic56 _ _ _ Shared03.fact492 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact510 : ¬(Finite (sp51)) :=
  propLogic34 _ _ fact509 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact511 : Countable (sp66) :=
  propLogic61 _ _ _ Shared01.fact179 Shared03.fact473 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact512 : Countable (sp51) :=
  propLogic36 _ _ fact511 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact513 : ¬(FirstCountableTopology (sp66)) :=
  propLogic54 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact514 : ¬(FirstCountableTopology (sp51)) :=
  propLogic34 _ _ fact513 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact515 : ¬(SecondCountableTopology (sp66)) :=
  propLogic54 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact516 : ¬(SecondCountableTopology (sp51)) :=
  propLogic34 _ _ fact515 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact517 : ¬(BaireSpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact476 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact518 : ¬(BaireSpace (sp51)) :=
  propLogic34 _ _ fact517 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact519 : T0Space (sp66) :=
  propLogic61 _ _ _ Shared01.fact212 Shared03.fact507 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact520 : T0Space (sp51) :=
  propLogic36 _ _ fact519 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact521 : T1Space (sp66) :=
  propLogic61 _ _ _ Shared01.fact201 Shared03.fact466 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact522 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact497 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact523 : ¬(T2Space (sp66)) :=
  propLogic56 _ _ _ Shared03.fact510 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact524 : CompactSpace (sp66) :=
  propLogic61 _ _ _ Shared01.fact194 Shared03.fact480 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic56 _ _ _ Shared03.fact514 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact526 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic54 _ _ _ Shared03.fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact527 : ¬(T1Space (sp59)) :=
  propLogic54 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic54 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact529 : ¬(T2Space (sp59)) :=
  propLogic54 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact530 : TopologyByExample.DSpace (sp59) :=
  propLogic61 _ _ _ Shared03.fact632 Shared01.fact202 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact531 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic61 _ _ _ Shared03.fact634 fact191 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact532 : TopologyByExample.SoberSpace (sp59) :=
  propLogic61 _ _ _ Shared03.fact633 Shared01.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact533 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic54 _ _ _ Shared03.fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact210 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact535 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact182 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact536 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact181 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact200 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact538 : CompactSpace (sp59) :=
  propLogic61 _ _ _ Shared03.fact645 Shared01.fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact539 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact195 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact540 : ¬(PrespectralSpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact196 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact541 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic61 _ _ _ Shared02.fact860 fact202 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic54 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact544 : ¬(Finite (sp59)) :=
  propLogic54 _ _ _ Shared03.fact660 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact545 : Countable (sp59) :=
  propLogic61 _ _ _ Shared03.fact656 Shared01.fact179 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact546 : ¬(FirstCountableTopology (sp59)) :=
  propLogic56 _ _ _ Shared01.fact177 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact547 : ¬(SecondCountableTopology (sp59)) :=
  propLogic56 _ _ _ Shared01.fact180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact548 : ¬(BaireSpace (sp59)) :=
  propLogic56 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact549 : T0Space (sp59) :=
  propLogic61 _ _ _ Shared03.fact619 Shared01.fact212 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact550 : TopologyByExample.TDSpace (sp64) :=
  propLogic36 _ _ Shared01.fact209 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact551 : ¬(T1Space (sp64)) :=
  have _h1174 : Nonempty (OnePoint ℚ) := condition74
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact552 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1177 : Nonempty (OnePoint ℚ) := condition74
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact553 : ¬(T2Space (sp64)) :=
  have _h1180 : Nonempty (OnePoint ℚ) := condition74
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact554 : TopologyByExample.DSpace (sp64) :=
  propLogic36 _ _ Shared01.fact202 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact555 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic36 _ _ fact191 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact556 : TopologyByExample.SoberSpace (sp64) :=
  propLogic36 _ _ Shared01.fact199 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact557 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic34 _ _ Shared01.fact178 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact558 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic34 _ _ Shared01.fact210 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact559 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic34 _ _ Shared01.fact182 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact560 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic34 _ _ Shared01.fact181 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact561 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic34 _ _ Shared01.fact200 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact562 : CompactSpace (sp64) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact563 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic34 _ _ Shared01.fact195 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact564 : ¬(PrespectralSpace (sp64)) :=
  propLogic34 _ _ Shared01.fact196 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact565 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic36 _ _ fact202 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact566 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic34 _ _ Shared01.fact208 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact567 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1209 : Nonempty (OnePoint ℚ) := condition74
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact568 : ¬(Finite (sp64)) :=
  propLogic34 _ _ Shared01.fact205 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact569 : Countable (sp64) :=
  propLogic36 _ _ Shared01.fact179 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact570 : ¬(FirstCountableTopology (sp64)) :=
  propLogic34 _ _ Shared01.fact177 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact571 : ¬(SecondCountableTopology (sp64)) :=
  propLogic34 _ _ Shared01.fact180 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact572 : ¬(BaireSpace (sp64)) :=
  propLogic34 _ _ Shared01.fact193 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact573 : T0Space (sp64) :=
  propLogic36 _ _ Shared01.fact212 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact574 : TopologyByExample.TDSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact209 Shared00.fact270 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact575 : T1Space (sp57) :=
  propLogic61 _ _ _ Shared01.fact201 Shared00.fact260 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact576 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact577 : ¬(T2Space (sp57)) :=
  propLogic56 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact578 : TopologyByExample.DSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact202 Shared00.fact261 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact579 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic61 _ _ _ fact191 Shared00.fact274 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact580 : TopologyByExample.SoberSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact199 Shared00.fact269 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact581 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic56 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact582 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic56 _ _ _ fact400 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact583 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact584 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic56 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact585 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic56 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact586 : CompactSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact194 Shared00.fact251 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact587 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic56 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact588 : ¬(PrespectralSpace (sp57)) :=
  propLogic56 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact589 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic61 _ _ _ fact202 Shared00.fact250 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact590 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic56 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact591 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact592 : ¬(Finite (sp57)) :=
  propLogic56 _ _ _ fact422 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact593 : Countable (sp57) :=
  propLogic61 _ _ _ Shared01.fact179 Shared00.fact259 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact594 : ¬(FirstCountableTopology (sp57)) :=
  propLogic56 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact595 : ¬(SecondCountableTopology (sp57)) :=
  propLogic56 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact596 : ¬(BaireSpace (sp57)) :=
  propLogic54 _ _ _ Shared01.fact193 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact597 : T0Space (sp57) :=
  propLogic61 _ _ _ Shared01.fact212 Shared00.fact272 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp65)))
private theorem fact598 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic65 _ _ _ Shared03.fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact599 : ¬(T1Space (sp21)) :=
  propLogic65 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact600 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic65 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact601 : ¬(T2Space (sp21)) :=
  propLogic65 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition602 : Nonempty (CofiniteTopology ℕ) := by
  have h1282 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1282
  have h1281 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1282
    exact (inferInstance))
  exact h1281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition603 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := by
  have h1284 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
  exact h1284
private theorem fact604 : ¬(TopologyByExample.DSpace (sp50)) :=
  have _h1283 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1285 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic38 _ _ _ Shared03.fact329 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact605 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic64 _ _ _ fact604 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact606 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have _h1290 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1291 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic44 _ _ _ _ _ Shared03.fact468 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic64 _ _ _ fact606 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have _h1296 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1297 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic43 _ _ _ Shared03.fact469 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact609 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic64 _ _ _ fact608 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact610 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic65 _ _ _ Shared03.fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact611 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h1304 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1305 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic44 _ _ _ _ _ Shared03.fact502 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic64 _ _ _ fact611 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact613 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h1310 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1311 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic43 _ _ _ Shared03.fact471 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic64 _ _ _ fact613 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact615 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h1316 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1317 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic43 _ _ _ Shared03.fact470 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact616 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic64 _ _ _ fact615 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact617 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ Shared03.fact325 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact618 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact619 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic41 _ _ _ Shared03.fact486 fact618 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact620 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic66 _ _ _ Shared03.fact650 fact619 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact621 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ Shared03.fact326 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact622 : CompactSpace (sp50) :=
  propLogic41 _ _ _ Shared03.fact480 fact621 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact623 : CompactSpace (sp21) :=
  propLogic66 _ _ _ Shared03.fact645 fact622 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact624 : LocallyCompactSpace (sp50) :=
  propLogic41 _ _ _ Shared03.fact485 fact617 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact625 : LocallyCompactSpace (sp21) :=
  propLogic66 _ _ _ Shared03.fact631 fact624 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact626 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ Shared03.fact326 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact627 : PrespectralSpace (sp50) :=
  propLogic41 _ _ _ Shared03.fact483 fact626 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact628 : PrespectralSpace (sp21) :=
  propLogic66 _ _ _ Shared02.fact485 fact627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact629 : TopologicalSpace.NoetherianSpace (sp50) :=
  propLogic41 _ _ _ Shared03.fact482 Shared03.fact326 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact630 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic1 _ _ fact629 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp50)))
private theorem fact631 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic66 _ _ _ Shared02.fact860 fact630 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact632 : TopologicalSpace.NoetherianSpace (sp21) :=
  propLogic66 _ _ _ Shared03.fact644 fact629 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic65 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact634 : ¬(Finite (sp21)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact635 : ¬(Countable (sp50)) :=
  have _h1358 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1359 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic38 _ _ _ Shared03.fact328 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact636 : ¬(Countable (sp21)) :=
  propLogic64 _ _ _ fact635 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact637 : FirstCountableTopology (sp50) :=
  propLogic41 _ _ _ Shared03.fact495 Shared03.fact331 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact638 : FirstCountableTopology (sp21) :=
  propLogic66 _ _ _ Shared03.fact658 fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact639 : ¬(SecondCountableTopology (sp50)) :=
  have _h1368 : Nonempty (CofiniteTopology ℕ) := condition602
  propLogic29 _ _ Shared03.fact335 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact640 : ¬(SecondCountableTopology (sp21)) :=
  propLogic64 _ _ _ fact639 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact641 : ¬(BaireSpace (sp50)) :=
  have _h1373 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1374 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic39 _ _ _ _ _ _ _ Shared03.fact476 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact642 : ¬(BaireSpace (sp21)) :=
  propLogic64 _ _ _ fact641 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact643 : T0Space (sp50) :=
  propLogic41 _ _ _ Shared03.fact507 Shared03.fact334 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact644 : T0Space (sp21) :=
  propLogic66 _ _ _ Shared03.fact619 fact643 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact645 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic7 _ _ _ Shared03.fact334 Shared03.fact325 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact646 : TopologyByExample.TDSpace (sp50) :=
  propLogic41 _ _ _ Shared03.fact501 fact645 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact647 : ¬(T1Space (sp50)) :=
  have _h1386 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1387 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic38 _ _ _ Shared03.fact338 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1390 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1391 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic47 _ _ _ Shared03.fact497 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact649 : ¬(T2Space (sp50)) :=
  have _h1394 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1395 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic43 _ _ _ Shared03.fact510 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact650 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h1398 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1399 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic43 _ _ _ Shared03.fact463 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact651 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1402 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1403 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic43 _ _ _ Shared03.fact514 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact652 : ¬(Finite (sp50)) :=
  have _h1406 : Nonempty (CofiniteTopology ℕ) := condition602
  have _h1407 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  propLogic43 _ _ _ Shared03.fact492 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact653 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic54 _ _ _ Shared02.fact791 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact654 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic56 _ _ _ fact653 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact655 : ¬(T1Space (sp9)) :=
  propLogic54 _ _ _ Shared02.fact538 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact656 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic54 _ _ _ Shared01.fact678 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact657 : ¬(T2Space (sp9)) :=
  propLogic54 _ _ _ Shared01.fact693 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact658 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic54 _ _ _ Shared02.fact519 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact659 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic54 _ _ _ Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact660 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic54 _ _ _ Shared02.fact533 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact661 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic54 _ _ _ Shared02.fact792 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact662 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic56 _ _ _ fact661 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact663 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact995 Shared03.fact333 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact664 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic61 _ _ _ Shared02.fact992 fact663 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact665 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic54 _ _ _ Shared03.fact975 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact666 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic56 _ _ _ fact665 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact667 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic54 _ _ _ Shared03.fact974 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact668 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic56 _ _ _ fact667 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact669 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact986 fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact670 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic61 _ _ _ Shared02.fact516 fact669 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact671 : CompactSpace (sp30) :=
  propLogic61 _ _ _ Shared02.fact985 fact621 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact672 : CompactSpace (sp9) :=
  propLogic61 _ _ _ Shared02.fact510 fact671 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact673 : LocallyCompactSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact985 fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact674 : LocallyCompactSpace (sp9) :=
  propLogic61 _ _ _ Shared02.fact515 fact673 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact675 : PrespectralSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact983 fact626 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact676 : PrespectralSpace (sp9) :=
  propLogic61 _ _ _ Shared02.fact512 fact675 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact677 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact981 Shared03.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact678 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic61 _ _ _ Shared02.fact982 fact677 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact679 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact980 Shared03.fact326 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact680 : TopologicalSpace.NoetherianSpace (sp9) :=
  propLogic61 _ _ _ Shared02.fact509 fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic54 _ _ _ Shared01.fact759 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact682 : ¬(Finite (sp9)) :=
  propLogic54 _ _ _ Shared01.fact677 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact683 : ¬(Countable (sp30)) :=
  propLogic56 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact684 : ¬(Countable (sp9)) :=
  propLogic56 _ _ _ fact683 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact685 : FirstCountableTopology (sp30) :=
  propLogic61 _ _ _ Shared03.fact992 Shared03.fact331 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact686 : FirstCountableTopology (sp9) :=
  propLogic61 _ _ _ Shared02.fact522 fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact687 : ¬(SecondCountableTopology (sp30)) :=
  propLogic56 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact688 : ¬(SecondCountableTopology (sp9)) :=
  propLogic56 _ _ _ fact687 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact689 : ¬(BaireSpace (sp9)) :=
  propLogic54 _ _ _ Shared02.fact505 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact690 : T0Space (sp30) :=
  propLogic61 _ _ _ Shared03.fact1001 Shared03.fact334 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact691 : T0Space (sp9) :=
  propLogic61 _ _ _ Shared02.fact531 fact690 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp30)))
private theorem fact692 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic54 _ _ _ Shared03.fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact693 : ¬(T1Space (sp14)) :=
  propLogic54 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact694 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic54 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact695 : ¬(T2Space (sp14)) :=
  propLogic54 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact696 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic43 _ _ _ Shared02.fact519 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact697 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic56 _ _ _ fact696 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic43 _ _ _ Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact699 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic56 _ _ _ fact698 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact700 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic43 _ _ _ Shared02.fact533 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact701 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic56 _ _ _ fact700 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact702 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic54 _ _ _ Shared03.fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact703 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact992 Shared03.fact333 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact704 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic61 _ _ _ Shared01.fact148 fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact705 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ Shared03.fact325 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact706 : TopologyByExample.BSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact544 fact705 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact707 : TopologyByExample.BSpace (sp14) :=
  propLogic61 _ _ _ Shared03.fact629 fact706 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact708 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact705 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact709 : TopologyByExample.CSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact548 fact708 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact710 : TopologyByExample.CSpace (sp14) :=
  propLogic61 _ _ _ Shared03.fact630 fact709 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact711 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact516 fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact712 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic61 _ _ _ Shared03.fact650 fact711 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact713 : CompactSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact510 fact621 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact714 : CompactSpace (sp14) :=
  propLogic61 _ _ _ Shared03.fact645 fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact715 : LocallyCompactSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact515 fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact716 : LocallyCompactSpace (sp14) :=
  propLogic61 _ _ _ Shared03.fact631 fact715 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact717 : PrespectralSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact512 fact626 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact718 : PrespectralSpace (sp14) :=
  propLogic61 _ _ _ Shared02.fact485 fact717 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact719 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact982 Shared03.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact720 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic61 _ _ _ Shared02.fact860 fact719 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact721 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact509 Shared03.fact326 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact722 : TopologicalSpace.NoetherianSpace (sp14) :=
  propLogic61 _ _ _ Shared03.fact644 fact721 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact723 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic54 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact724 : ¬(Finite (sp14)) :=
  propLogic54 _ _ _ Shared03.fact660 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact725 : ¬(Countable (sp41)) :=
  propLogic38 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact726 : ¬(Countable (sp14)) :=
  propLogic56 _ _ _ fact725 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact727 : FirstCountableTopology (sp41) :=
  propLogic63 _ _ _ Shared02.fact522 Shared03.fact331 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact728 : FirstCountableTopology (sp14) :=
  propLogic61 _ _ _ Shared03.fact658 fact727 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact729 : ¬(SecondCountableTopology (sp41)) :=
  propLogic38 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact730 : ¬(SecondCountableTopology (sp14)) :=
  propLogic56 _ _ _ fact729 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact731 : ¬(BaireSpace (sp41)) :=
  propLogic43 _ _ _ Shared02.fact505 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact732 : ¬(BaireSpace (sp14)) :=
  propLogic56 _ _ _ fact731 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact733 : T0Space (sp41) :=
  propLogic63 _ _ _ Shared02.fact531 Shared03.fact334 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact734 : T0Space (sp14) :=
  propLogic61 _ _ _ Shared03.fact619 fact733 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact735 : TopologyByExample.TDSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact535 fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact736 : ¬(T1Space (sp41)) :=
  propLogic43 _ _ _ Shared02.fact538 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact737 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic43 _ _ _ Shared01.fact678 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact738 : ¬(T2Space (sp41)) :=
  propLogic43 _ _ _ Shared01.fact693 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact739 : AlexandrovDiscrete (sp41) :=
  propLogic63 _ _ _ Shared02.fact514 Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact740 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic43 _ _ _ Shared01.fact759 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact741 : ¬(Finite (sp41)) :=
  propLogic43 _ _ _ Shared01.fact677 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact742 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact60 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact743 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic64 _ _ _ fact742 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact744 : ¬(T1Space (sp3)) :=
  propLogic65 _ _ _ Shared02.fact469 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact745 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic65 _ _ _ Shared02.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact746 : ¬(T2Space (sp3)) :=
  propLogic65 _ _ _ Shared02.fact470 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact747 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic54 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact748 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic64 _ _ _ fact747 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact749 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact65 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact750 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic64 _ _ _ fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact751 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact58 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic64 _ _ _ fact751 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact753 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic56 _ _ _ Shared02.fact27 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact754 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic64 _ _ _ fact753 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact755 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact333 Shared02.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact756 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic66 _ _ _ Shared03.fact1032 fact755 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact757 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic64 _ _ _ fact757 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact34 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic64 _ _ _ fact759 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact761 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact43 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact762 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic64 _ _ _ fact761 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact763 : ¬(CompactSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact764 : ¬(CompactSpace (sp3)) :=
  propLogic64 _ _ _ fact763 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact765 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact49 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact766 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic64 _ _ _ fact765 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact767 : ¬(PrespectralSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact42 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact768 : ¬(PrespectralSpace (sp3)) :=
  propLogic64 _ _ _ fact767 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact769 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic65 _ _ _ Shared03.fact847 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic65 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic65 _ _ _ Shared02.fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact772 : ¬(Finite (sp3)) :=
  propLogic65 _ _ _ Shared03.fact1025 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact773 : ¬(Countable (sp16)) :=
  propLogic54 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact774 : ¬(Countable (sp3)) :=
  propLogic64 _ _ _ fact773 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact775 : ¬(FirstCountableTopology (sp16)) :=
  propLogic56 _ _ _ Shared02.fact46 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact776 : ¬(FirstCountableTopology (sp3)) :=
  propLogic64 _ _ _ fact775 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact777 : ¬(SecondCountableTopology (sp16)) :=
  propLogic56 _ _ _ Shared02.fact55 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact778 : ¬(SecondCountableTopology (sp3)) :=
  propLogic64 _ _ _ fact777 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact779 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
private theorem fact780 : BaireSpace (sp16) :=
  propLogic61 _ _ _ fact779 Shared02.fact33 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact781 : BaireSpace (sp3) :=
  propLogic66 _ _ _ Shared03.fact842 fact780 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact782 : T0Space (sp16) :=
  propLogic61 _ _ _ Shared03.fact334 Shared02.fact62 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact783 : T0Space (sp3) :=
  propLogic66 _ _ _ Shared03.fact895 fact782 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp16)))
private theorem fact784 : TopologyByExample.TDSpace (sp6) :=
  propLogic61 _ _ _ Shared00.fact270 Shared00.fact421 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact785 : ¬(T1Space (sp6)) :=
  propLogic56 _ _ _ Shared00.fact424 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic54 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact787 : ¬(T2Space (sp6)) :=
  propLogic54 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact788 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic56 _ _ _ Shared00.fact404 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic56 _ _ _ Shared00.fact427 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic56 _ _ _ Shared00.fact419 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact791 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic54 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic54 _ _ _ fact400 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic54 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic54 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic54 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact796 : CompactSpace (sp6) :=
  propLogic61 _ _ _ Shared00.fact251 Shared00.fact393 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact797 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic54 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact798 : ¬(PrespectralSpace (sp6)) :=
  propLogic54 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact799 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic56 _ _ _ Shared00.fact390 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic54 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic54 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact802 : ¬(Finite (sp6)) :=
  propLogic54 _ _ _ fact422 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact803 : ¬(Countable (sp6)) :=
  propLogic56 _ _ _ Shared00.fact402 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact804 : ¬(FirstCountableTopology (sp6)) :=
  propLogic54 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact805 : ¬(SecondCountableTopology (sp6)) :=
  propLogic54 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact806 : BaireSpace (sp6) :=
  propLogic61 _ _ _ Shared00.fact248 Shared00.fact388 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact807 : T0Space (sp6) :=
  propLogic61 _ _ _ Shared00.fact272 Shared00.fact422 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact808 : TopologyByExample.TDSpace (sp33) :=
  propLogic41 _ _ _ Shared00.fact270 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact809 : TopologyByExample.TDSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact543 fact808 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition810 : Nonempty (sp65) := by
  have h1723 : Nonempty (sp65) := inferInstance
  exact h1723
private theorem fact811 : ¬(T1Space (sp33)) :=
  have _h1724 : Nonempty (sp65) := condition810
  have _h1725 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact320 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact812 : ¬(T1Space (sp20)) :=
  propLogic56 _ _ _ fact811 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact538 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact814 : ¬(T2Space (sp20)) :=
  propLogic54 _ _ _ Shared03.fact548 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact815 : TopologyByExample.DSpace (sp33) :=
  propLogic41 _ _ _ Shared00.fact261 Shared03.fact311 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact816 : TopologyByExample.DSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact533 fact815 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact817 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact818 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact819 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic54 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact584 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact558 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact557 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact823 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  have _h1750 : Nonempty (sp65) := condition810
  have _h1751 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ fact408 («conditional_rule.product-core-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact824 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic56 _ _ _ fact823 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact825 : CompactSpace (sp33) :=
  propLogic41 _ _ _ Shared00.fact251 Shared03.fact306 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact826 : CompactSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact520 fact825 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact827 : ¬(LocallyCompactSpace (sp33)) :=
  have _h1760 : Nonempty (sp65) := condition810
  have _h1761 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic47 _ _ _ fact407 («conditional_rule.product-locally-compact-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact828 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic56 _ _ _ fact827 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact829 : ¬(PrespectralSpace (sp33)) :=
  have _h1766 : Nonempty (sp65) := condition810
  have _h1767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ fact412 («conditional_rule.product-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact830 : ¬(PrespectralSpace (sp20)) :=
  propLogic56 _ _ _ fact829 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact831 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  have _h1772 : Nonempty (sp65) := condition810
  have _h1773 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic40 _ _ _ _ _ Shared03.fact305 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact832 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic56 _ _ _ fact831 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  have _h1778 : Nonempty (sp65) := condition810
  have _h1779 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact315 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact834 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic56 _ _ _ fact833 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact835 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact552 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact836 : ¬(Finite (sp20)) :=
  propLogic54 _ _ _ Shared03.fact579 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact837 : ¬(Countable (sp20)) :=
  propLogic54 _ _ _ Shared03.fact531 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact838 : ¬(FirstCountableTopology (sp20)) :=
  propLogic54 _ _ _ Shared03.fact535 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact839 : ¬(SecondCountableTopology (sp20)) :=
  propLogic54 _ _ _ Shared03.fact578 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact840 : BaireSpace (sp33) :=
  have _h1794 : Nonempty (sp65) := condition810
  have _h1795 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic45 _ _ _ _ _ _ _ Shared00.fact248 Shared03.fact308 Shared03.fact323 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : BaireSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact516 fact840 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact842 : T0Space (sp33) :=
  propLogic41 _ _ _ Shared00.fact272 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact843 : T0Space (sp20) :=
  propLogic61 _ _ _ Shared03.fact545 fact842 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp33)))
private theorem fact844 : TopologyByExample.TDSpace (sp39) :=
  propLogic41 _ _ _ Shared00.fact270 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact845 : TopologyByExample.TDSpace (sp23) :=
  propLogic61 _ _ _ Shared03.fact543 fact844 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact846 : T1Space (sp39) :=
  propLogic41 _ _ _ Shared00.fact260 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact847 : T1Space (sp23) :=
  propLogic61 _ _ _ Shared03.fact528 fact846 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact848 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic54 _ _ _ Shared03.fact538 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact849 : ¬(T2Space (sp23)) :=
  propLogic54 _ _ _ Shared03.fact548 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact850 : TopologyByExample.DSpace (sp39) :=
  propLogic41 _ _ _ Shared00.fact261 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact851 : TopologyByExample.DSpace (sp23) :=
  propLogic61 _ _ _ Shared03.fact533 fact850 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact852 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic54 _ _ _ Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact853 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic54 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact854 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic54 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic54 _ _ _ Shared03.fact584 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic54 _ _ _ Shared03.fact558 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact857 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic54 _ _ _ Shared03.fact557 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact858 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  have _h1832 : Nonempty (sp65) := condition810
  have _h1833 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic43 _ _ _ fact408 («conditional_rule.product-core-compact» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact859 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic56 _ _ _ fact858 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact860 : CompactSpace (sp39) :=
  propLogic41 _ _ _ Shared00.fact251 Shared02.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact861 : CompactSpace (sp23) :=
  propLogic61 _ _ _ Shared03.fact520 fact860 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact862 : ¬(LocallyCompactSpace (sp39)) :=
  have _h1842 : Nonempty (sp65) := condition810
  have _h1843 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic47 _ _ _ fact407 («conditional_rule.product-locally-compact-factors» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact863 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic56 _ _ _ fact862 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact864 : ¬(PrespectralSpace (sp39)) :=
  have _h1848 : Nonempty (sp65) := condition810
  have _h1849 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic43 _ _ _ fact412 («conditional_rule.product-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact865 : ¬(PrespectralSpace (sp23)) :=
  propLogic56 _ _ _ fact864 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact866 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h1854 : Nonempty (sp65) := condition810
  have _h1855 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic40 _ _ _ _ _ Shared02.fact11 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact867 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic56 _ _ _ fact866 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h1860 : Nonempty (sp65) := condition810
  have _h1861 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact20 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic56 _ _ _ fact868 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic54 _ _ _ Shared03.fact552 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact871 : ¬(Finite (sp23)) :=
  propLogic54 _ _ _ Shared03.fact579 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact872 : ¬(Countable (sp23)) :=
  propLogic54 _ _ _ Shared03.fact531 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact873 : ¬(FirstCountableTopology (sp23)) :=
  propLogic54 _ _ _ Shared03.fact535 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact874 : ¬(SecondCountableTopology (sp23)) :=
  propLogic54 _ _ _ Shared03.fact578 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact875 : BaireSpace (sp39) :=
  have _h1876 : Nonempty (sp65) := condition810
  have _h1877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic45 _ _ _ _ _ _ _ Shared00.fact248 Shared02.fact7 Shared02.fact9 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact876 : BaireSpace (sp23) :=
  propLogic61 _ _ _ Shared03.fact516 fact875 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact877 : T0Space (sp39) :=
  propLogic41 _ _ _ Shared00.fact272 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact878 : T0Space (sp23) :=
  propLogic61 _ _ _ Shared03.fact545 fact877 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp39)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic65 _ _ _ Shared03.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact880 : ¬(T1Space (sp18)) :=
  propLogic65 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1890 : Nonempty (sp65) := condition810
  have _h1891 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic46 _ _ _ Shared02.fact19 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact882 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic64 _ _ _ fact881 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact883 : ¬(T2Space (sp39)) :=
  have _h1896 : Nonempty (sp65) := condition810
  have _h1897 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact24 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact884 : ¬(T2Space (sp18)) :=
  propLogic64 _ _ _ fact883 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact885 : TopologyByExample.DSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact576 fact850 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact886 : TopologyByExample.SoberSpace (sp39) :=
  propLogic41 _ _ _ Shared00.fact269 Shared02.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact887 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic2 _ _ fact886 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp39)))
private theorem fact888 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact564 fact887 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact889 : TopologyByExample.SoberSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact563 fact886 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact890 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h1912 : Nonempty (sp65) := condition810
  have _h1913 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact3 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact891 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic64 _ _ _ fact890 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h1918 : Nonempty (sp65) := condition810
  have _h1919 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic42 _ _ _ _ _ Shared02.fact21 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact893 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic64 _ _ _ fact892 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact894 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h1924 : Nonempty (sp65) := condition810
  have _h1925 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact5 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact895 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic64 _ _ _ fact894 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact896 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h1930 : Nonempty (sp65) := condition810
  have _h1931 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact4 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact897 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic64 _ _ _ fact896 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact898 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic64 _ _ _ fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact899 : CompactSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact569 fact860 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact900 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic64 _ _ _ fact862 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact901 : ¬(PrespectralSpace (sp18)) :=
  propLogic64 _ _ _ fact864 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact902 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic64 _ _ _ fact866 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact903 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic64 _ _ _ fact868 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact904 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1948 : Nonempty (sp65) := condition810
  have _h1949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact1 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact905 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic64 _ _ _ fact904 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact906 : ¬(Finite (sp39)) :=
  have _h1954 : Nonempty (sp65) := condition810
  have _h1955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact16 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact907 : ¬(Finite (sp18)) :=
  propLogic64 _ _ _ fact906 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact908 : ¬(Countable (sp39)) :=
  have _h1960 : Nonempty (sp65) := condition810
  have _h1961 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic38 _ _ _ Shared02.fact14 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact909 : ¬(Countable (sp18)) :=
  propLogic64 _ _ _ fact908 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact910 : ¬(FirstCountableTopology (sp39)) :=
  have _h1966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic29 _ _ Shared00.fact265 («conditional_rule.product-first-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact911 : ¬(FirstCountableTopology (sp18)) :=
  propLogic64 _ _ _ fact910 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact912 : ¬(SecondCountableTopology (sp39)) :=
  have _h1971 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition75
  propLogic29 _ _ Shared00.fact268 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact913 : ¬(SecondCountableTopology (sp18)) :=
  propLogic64 _ _ _ fact912 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact914 : BaireSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact746 fact875 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact915 : T0Space (sp18) :=
  propLogic66 _ _ _ Shared03.fact575 fact877 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp39)))
private theorem fact916 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic34 _ _ fact743 («conditional_rule.open-extension-t-d» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition917 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1982 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1982
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition918 : Nonempty (sp3) := by
  have h1983 : Nonempty TopologyByExample.PosetTwoZeros := condition917
  let : Nonempty TopologyByExample.PosetTwoZeros := h1983
  have h1981 : Nonempty (sp3) := inferInstance
  exact h1981
private theorem fact919 : ¬(T1Space (sp0)) :=
  have _h1984 : Nonempty (sp3) := condition918
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp3)))
private theorem fact920 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h1987 : Nonempty (sp3) := condition918
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp3)))
private theorem fact921 : ¬(T2Space (sp0)) :=
  have _h1990 : Nonempty (sp3) := condition918
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp3)))
private theorem fact922 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic34 _ _ fact748 («conditional_rule.open-extension-d-space» (X := (sp3)))
private theorem fact923 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic34 _ _ fact750 («conditional_rule.open-extension-well-filtered» (X := (sp3)))
private theorem fact924 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic34 _ _ fact752 («conditional_rule.open-extension-sober» (X := (sp3)))
private theorem fact925 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic34 _ _ fact754 («conditional_rule.open-extension-alexandrov» (X := (sp3)))
private theorem fact926 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic36 _ _ fact756 («conditional_rule.open-extension-scott» (X := (sp3)))
private theorem fact927 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic34 _ _ fact758 («conditional_rule.open-extension-b-space» (X := (sp3)))
private theorem fact928 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic34 _ _ fact760 («conditional_rule.open-extension-c-space» (X := (sp3)))
private theorem fact929 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic34 _ _ fact762 («conditional_rule.open-extension-core-compact» (X := (sp3)))
private theorem fact930 : CompactSpace (sp0) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp3)))
private theorem fact931 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic34 _ _ fact766 («conditional_rule.open-extension-locally-compact» (X := (sp3)))
private theorem fact932 : ¬(PrespectralSpace (sp0)) :=
  propLogic34 _ _ fact768 («conditional_rule.open-extension-compact-open-basis» (X := (sp3)))
private theorem fact933 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic34 _ _ fact769 («conditional_rule.open-extension-coherent» (X := (sp3)))
private theorem fact934 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic34 _ _ fact770 («conditional_rule.open-extension-noetherian» (X := (sp3)))
private theorem fact935 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2019 : Nonempty (sp3) := condition918
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp3)))
private theorem fact936 : ¬(Finite (sp0)) :=
  propLogic34 _ _ fact772 («conditional_rule.open-extension-finite» (X := (sp3)))
private theorem fact937 : ¬(Countable (sp0)) :=
  propLogic34 _ _ fact774 («conditional_rule.open-extension-countable» (X := (sp3)))
private theorem fact938 : ¬(FirstCountableTopology (sp0)) :=
  propLogic34 _ _ fact776 («conditional_rule.open-extension-first-countable» (X := (sp3)))
private theorem fact939 : ¬(SecondCountableTopology (sp0)) :=
  propLogic34 _ _ fact778 («conditional_rule.open-extension-second-countable» (X := (sp3)))
private theorem fact940 : BaireSpace (sp0) :=
  propLogic36 _ _ fact781 («conditional_rule.open-extension-baire» (X := (sp3)))
private theorem fact941 : T0Space (sp0) :=
  propLogic36 _ _ fact783 («conditional_rule.open-extension-t0» (X := (sp3)))
private theorem fact942 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact972 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact943 : ¬(T1Space (sp2)) :=
  propLogic64 _ _ _ Shared02.fact974 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact944 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact966 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact945 : ¬(T2Space (sp2)) :=
  propLogic64 _ _ _ Shared02.fact975 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact946 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact963 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact947 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact976 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact948 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact971 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact949 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic64 _ _ _ Shared02.fact956 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact950 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic66 _ _ _ Shared01.fact1063 Shared02.fact969 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact951 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic65 _ _ _ Shared02.fact742 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact952 : TopologyByExample.CSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact744 Shared02.fact958 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact953 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact755 Shared02.fact961 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact954 : CompactSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact752 Shared02.fact960 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact955 : LocallyCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact745 Shared02.fact967 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact956 : ¬(PrespectralSpace (sp2)) :=
  propLogic65 _ _ _ Shared02.fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact957 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact959 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact958 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact968 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact959 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact977 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact960 : ¬(Finite (sp2)) :=
  propLogic64 _ _ _ Shared02.fact964 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact961 : ¬(Countable (sp2)) :=
  propLogic64 _ _ _ Shared02.fact962 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact962 : ¬(FirstCountableTopology (sp2)) :=
  propLogic64 _ _ _ Shared02.fact965 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact963 : ¬(SecondCountableTopology (sp2)) :=
  propLogic64 _ _ _ Shared02.fact970 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact964 : BaireSpace (sp2) :=
  propLogic66 _ _ _ Shared01.fact1053 Shared02.fact957 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact965 : T0Space (sp2) :=
  propLogic66 _ _ _ Shared02.fact735 Shared02.fact973 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact966 : CompactSpace (sp13) :=
  propLogic66 _ _ _ Shared02.fact752 Shared02.fact706 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic64 _ _ _ Shared02.fact718 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact968 : ¬(Finite (sp13)) :=
  propLogic64 _ _ _ Shared02.fact713 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact969 : ¬(Countable (sp13)) :=
  propLogic64 _ _ _ Shared02.fact710 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact970 : ¬(SecondCountableTopology (sp13)) :=
  propLogic64 _ _ _ Shared02.fact721 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact971 : TopologyByExample.TDSpace (sp62) :=
  propLogic61 _ _ _ Shared02.fact437 Shared00.fact270 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact972 : T1Space (sp62) :=
  propLogic61 _ _ _ Shared02.fact440 Shared00.fact260 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact974 : ¬(T2Space (sp62)) :=
  propLogic56 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact975 : TopologyByExample.DSpace (sp62) :=
  propLogic61 _ _ _ Shared02.fact428 Shared00.fact261 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact976 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic61 _ _ _ Shared02.fact441 Shared00.fact274 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact977 : TopologyByExample.SoberSpace (sp62) :=
  propLogic61 _ _ _ Shared02.fact436 Shared00.fact269 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact978 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic56 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact979 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic56 _ _ _ fact400 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact980 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact981 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic56 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact982 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic56 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact983 : ¬(CompactSpace (sp62)) :=
  propLogic54 _ _ _ Shared02.fact422 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact984 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic56 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact985 : ¬(PrespectralSpace (sp62)) :=
  propLogic56 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact986 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic61 _ _ _ Shared02.fact421 Shared00.fact250 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact987 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic56 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact989 : ¬(Finite (sp62)) :=
  propLogic56 _ _ _ fact422 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact990 : ¬(Countable (sp62)) :=
  propLogic54 _ _ _ Shared02.fact426 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact991 : ¬(FirstCountableTopology (sp62)) :=
  propLogic56 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact992 : ¬(SecondCountableTopology (sp62)) :=
  propLogic56 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact993 : BaireSpace (sp62) :=
  propLogic61 _ _ _ Shared02.fact415 Shared00.fact248 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact994 : T0Space (sp62) :=
  propLogic61 _ _ _ Shared02.fact439 Shared00.fact272 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact995 : ¬(T1Space (sp16)) :=
  propLogic56 _ _ _ Shared02.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact996 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact48 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact997 : ¬(T2Space (sp16)) :=
  propLogic56 _ _ _ Shared02.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact998 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact327 Shared02.fact36 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact51 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic56 _ _ _ Shared02.fact66 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1001 : ¬(Finite (sp16)) :=
  propLogic56 _ _ _ Shared02.fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1002 : TopologyByExample.TDSpace (sp28) :=
  propLogic63 _ _ _ Shared00.fact270 Shared03.fact445 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1003 : ¬(T1Space (sp28)) :=
  propLogic38 _ _ _ Shared03.fact448 («conditional_rule.sum-t1» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1004 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic38 _ _ _ Shared03.fact436 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1005 : ¬(T2Space (sp28)) :=
  propLogic38 _ _ _ Shared03.fact450 («conditional_rule.sum-t2» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1006 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic38 _ _ _ Shared03.fact427 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1007 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic38 _ _ _ Shared03.fact435 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1008 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic38 _ _ _ Shared03.fact443 («conditional_rule.sum-sober» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1009 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic43 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1010 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic38 _ _ _ Shared03.fact429 («conditional_rule.sum-scott» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1011 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic43 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1012 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1013 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic43 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1014 : CompactSpace (sp28) :=
  propLogic63 _ _ _ Shared00.fact251 Shared03.fact416 («conditional_rule.sum-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1015 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic43 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1016 : ¬(PrespectralSpace (sp28)) :=
  propLogic43 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1017 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic63 _ _ _ Shared00.fact250 Shared02.fact72 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic38 _ _ _ Shared03.fact458 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1020 : ¬(Finite (sp28)) :=
  propLogic38 _ _ _ Shared03.fact430 («conditional_rule.sum-finite» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1021 : ¬(Countable (sp28)) :=
  propLogic38 _ _ _ Shared03.fact425 («conditional_rule.sum-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1022 : ¬(FirstCountableTopology (sp28)) :=
  propLogic43 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1023 : ¬(SecondCountableTopology (sp28)) :=
  propLogic38 _ _ _ Shared03.fact441 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1024 : BaireSpace (sp28) :=
  propLogic63 _ _ _ Shared00.fact248 Shared03.fact410 («conditional_rule.sum-baire» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1025 : T0Space (sp28) :=
  propLogic63 _ _ _ Shared00.fact272 Shared03.fact434 («conditional_rule.sum-t0» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1026 : TopologyByExample.TDSpace (sp53) :=
  propLogic63 _ _ _ Shared03.fact543 Shared00.fact270 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1027 : T1Space (sp53) :=
  propLogic63 _ _ _ Shared03.fact528 Shared00.fact260 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1028 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact538 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1029 : ¬(T2Space (sp53)) :=
  propLogic43 _ _ _ Shared03.fact548 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1030 : TopologyByExample.DSpace (sp53) :=
  propLogic63 _ _ _ Shared03.fact533 Shared00.fact261 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1031 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1032 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1033 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic43 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1034 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact584 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1035 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact558 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1036 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact557 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1037 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic38 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1038 : CompactSpace (sp53) :=
  propLogic63 _ _ _ Shared03.fact520 Shared00.fact251 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1039 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic38 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1040 : ¬(PrespectralSpace (sp53)) :=
  propLogic38 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1041 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic63 _ _ _ Shared02.fact361 Shared00.fact250 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1042 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic38 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact552 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1044 : ¬(Finite (sp53)) :=
  propLogic43 _ _ _ Shared03.fact579 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1045 : ¬(Countable (sp53)) :=
  propLogic43 _ _ _ Shared03.fact531 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1046 : ¬(FirstCountableTopology (sp53)) :=
  propLogic43 _ _ _ Shared03.fact535 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1047 : ¬(SecondCountableTopology (sp53)) :=
  propLogic43 _ _ _ Shared03.fact578 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1048 : BaireSpace (sp53) :=
  propLogic63 _ _ _ Shared03.fact516 Shared00.fact248 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1049 : T0Space (sp53) :=
  propLogic63 _ _ _ Shared03.fact545 Shared00.fact272 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp65)))
private theorem fact1050 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic54 _ _ _ Shared03.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1051 : ¬(T1Space (sp48)) :=
  propLogic54 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1052 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic56 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1053 : ¬(T2Space (sp48)) :=
  propLogic56 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1054 : TopologyByExample.DSpace (sp48) :=
  propLogic61 _ _ _ Shared03.fact576 Shared00.fact261 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1055 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic61 _ _ _ Shared03.fact564 Shared00.fact274 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1056 : TopologyByExample.SoberSpace (sp48) :=
  propLogic61 _ _ _ Shared03.fact563 Shared00.fact269 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1057 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic56 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1058 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic56 _ _ _ fact400 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1060 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic56 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1061 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic56 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1062 : CompactSpace (sp48) :=
  propLogic61 _ _ _ Shared03.fact569 Shared00.fact251 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1063 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic56 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1064 : ¬(PrespectralSpace (sp48)) :=
  propLogic56 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1065 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic61 _ _ _ Shared03.fact747 Shared00.fact250 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic56 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1067 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic56 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1068 : ¬(Finite (sp48)) :=
  propLogic56 _ _ _ fact422 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1069 : ¬(Countable (sp48)) :=
  propLogic54 _ _ _ Shared03.fact748 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1070 : ¬(FirstCountableTopology (sp48)) :=
  propLogic56 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1071 : ¬(SecondCountableTopology (sp48)) :=
  propLogic56 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1072 : BaireSpace (sp48) :=
  propLogic61 _ _ _ Shared03.fact746 Shared00.fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1073 : T0Space (sp48) :=
  propLogic61 _ _ _ Shared03.fact575 Shared00.fact272 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact1074 : TopologyByExample.TDSpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1097 Shared00.fact270 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1075 : T1Space (sp55) :=
  propLogic63 _ _ _ Shared02.fact1101 Shared00.fact260 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1076 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic38 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1077 : ¬(T2Space (sp55)) :=
  propLogic38 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1078 : TopologyByExample.DSpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1093 Shared00.fact261 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1079 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1102 Shared00.fact274 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1080 : TopologyByExample.SoberSpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1095 Shared00.fact269 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1081 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic38 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1082 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic38 _ _ _ fact400 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1083 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic38 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1084 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic38 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1085 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic38 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1086 : CompactSpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1085 Shared00.fact251 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1087 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic38 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1088 : ¬(PrespectralSpace (sp55)) :=
  propLogic38 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1089 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1084 Shared00.fact250 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1090 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic38 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1091 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic38 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1092 : ¬(Finite (sp55)) :=
  propLogic38 _ _ _ fact422 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1093 : ¬(Countable (sp55)) :=
  propLogic43 _ _ _ Shared02.fact1090 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1094 : ¬(FirstCountableTopology (sp55)) :=
  propLogic38 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1095 : ¬(SecondCountableTopology (sp55)) :=
  propLogic38 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1096 : BaireSpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1081 Shared00.fact248 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1097 : T0Space (sp55) :=
  propLogic63 _ _ _ Shared02.fact1100 Shared00.fact272 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp65)))
private theorem fact1098 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic34 _ _ fact742 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1099 : Nonempty (sp16) := by
  have h2349 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h2349
  have h2348 : Nonempty (sp16) := inferInstance
  exact h2348
private theorem fact1100 : ¬(T1Space (sp4)) :=
  have _h2350 : Nonempty (sp16) := condition1099
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact1101 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2353 : Nonempty (sp16) := condition1099
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact1102 : ¬(T2Space (sp4)) :=
  have _h2356 : Nonempty (sp16) := condition1099
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact1103 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic34 _ _ fact747 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact1104 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic34 _ _ fact749 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact1105 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic34 _ _ fact751 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact1106 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic34 _ _ fact753 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact1107 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic36 _ _ fact755 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact1108 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic34 _ _ fact757 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact1109 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic34 _ _ fact759 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact1110 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic34 _ _ fact761 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact1111 : CompactSpace (sp4) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact1112 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic34 _ _ fact765 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact1113 : ¬(PrespectralSpace (sp4)) :=
  propLogic34 _ _ fact767 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact1114 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic36 _ _ fact998 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact1115 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic34 _ _ fact999 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2385 : Nonempty (sp16) := condition1099
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1117 : ¬(Finite (sp4)) :=
  propLogic34 _ _ fact1001 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact1118 : ¬(Countable (sp4)) :=
  propLogic34 _ _ fact773 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact1119 : ¬(FirstCountableTopology (sp4)) :=
  propLogic34 _ _ fact775 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact1120 : ¬(SecondCountableTopology (sp4)) :=
  propLogic34 _ _ fact777 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact1121 : BaireSpace (sp4) :=
  propLogic36 _ _ fact780 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact1122 : T0Space (sp4) :=
  propLogic36 _ _ fact782 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact1123 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1030 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1124 : ¬(T1Space (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1032 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1125 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1126 : ¬(T2Space (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1033 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1127 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1022 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1128 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1034 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1129 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1029 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1012 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1131 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact1063 Shared01.fact1027 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic65 _ _ _ Shared02.fact742 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1133 : TopologyByExample.CSpace (sp8) :=
  propLogic66 _ _ _ Shared02.fact744 Shared01.fact1016 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1134 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic66 _ _ _ Shared02.fact755 Shared01.fact1020 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1135 : CompactSpace (sp8) :=
  propLogic66 _ _ _ Shared02.fact752 Shared01.fact1019 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1136 : LocallyCompactSpace (sp8) :=
  propLogic66 _ _ _ Shared02.fact745 Shared01.fact1026 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1137 : ¬(PrespectralSpace (sp8)) :=
  propLogic65 _ _ _ Shared02.fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1138 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact1054 Shared01.fact1018 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic65 _ _ _ Shared01.fact1062 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1035 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1141 : ¬(Finite (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1023 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1142 : ¬(Countable (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1021 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1143 : ¬(FirstCountableTopology (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1024 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1144 : ¬(SecondCountableTopology (sp8)) :=
  propLogic64 _ _ _ Shared01.fact1028 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1145 : BaireSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact1053 Shared01.fact1013 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1146 : T0Space (sp8) :=
  propLogic66 _ _ _ Shared02.fact735 Shared01.fact1031 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1147 : TopologyByExample.TDSpace (sp7) :=
  propLogic61 _ _ _ Shared00.fact270 Shared03.fact391 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1148 : ¬(T1Space (sp7)) :=
  propLogic56 _ _ _ Shared03.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic54 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1150 : ¬(T2Space (sp7)) :=
  propLogic54 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1151 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact381 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1152 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact397 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1153 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic54 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic54 _ _ _ fact400 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic54 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic54 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1158 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic54 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1159 : CompactSpace (sp7) :=
  propLogic61 _ _ _ Shared00.fact251 Shared03.fact374 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1160 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic54 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1161 : ¬(PrespectralSpace (sp7)) :=
  propLogic54 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1162 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact372 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic54 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic54 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1165 : ¬(Finite (sp7)) :=
  propLogic54 _ _ _ fact422 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1166 : Countable (sp7) :=
  propLogic61 _ _ _ Shared00.fact259 Shared03.fact379 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1167 : ¬(FirstCountableTopology (sp7)) :=
  propLogic54 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1168 : ¬(SecondCountableTopology (sp7)) :=
  propLogic54 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1169 : BaireSpace (sp7) :=
  propLogic61 _ _ _ Shared00.fact248 Shared03.fact371 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1170 : T0Space (sp7) :=
  propLogic61 _ _ _ Shared00.fact272 Shared03.fact392 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1171 : TopologyByExample.TDSpace (sp17) :=
  propLogic36 _ _ fact284 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1172 : Nonempty (sp36) := by
  have h2499 : Nonempty (OnePoint ℚ) := condition74
  let : Nonempty (OnePoint ℚ) := h2499
  have h2498 : Nonempty (sp36) := inferInstance
  exact h2498
private theorem fact1173 : ¬(T1Space (sp17)) :=
  have _h2500 : Nonempty (sp36) := condition1172
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2503 : Nonempty (sp36) := condition1172
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1175 : ¬(T2Space (sp17)) :=
  have _h2506 : Nonempty (sp36) := condition1172
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1176 : TopologyByExample.DSpace (sp17) :=
  propLogic36 _ _ fact288 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic34 _ _ fact289 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1178 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic34 _ _ fact290 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1179 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic92 _ _ fact291 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1180 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic99 _ _ _ fact292 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1181 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic34 _ _ fact293 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1182 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic34 _ _ fact294 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1183 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic34 _ _ fact295 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1184 : CompactSpace (sp17) :=
  propLogic36 _ _ fact296 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1185 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic34 _ _ fact297 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1186 : ¬(PrespectralSpace (sp17)) :=
  propLogic34 _ _ fact298 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1187 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic34 _ _ fact299 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic34 _ _ fact300 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2535 : Nonempty (sp36) := condition1172
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1190 : ¬(Finite (sp17)) :=
  propLogic34 _ _ fact302 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1191 : Countable (sp17) :=
  propLogic36 _ _ fact303 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1192 : ¬(FirstCountableTopology (sp17)) :=
  propLogic34 _ _ fact304 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1193 : ¬(SecondCountableTopology (sp17)) :=
  propLogic34 _ _ fact305 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1194 : BaireSpace (sp17) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1195 : T0Space (sp17) :=
  propLogic36 _ _ fact307 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1196 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic65 _ _ _ Shared03.fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1197 : ¬(T1Space (sp12)) :=
  propLogic65 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic65 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1199 : ¬(T2Space (sp12)) :=
  propLogic65 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1200 : TopologyByExample.DSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact632 fact815 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1201 : TopologyByExample.SoberSpace (sp33) :=
  propLogic41 _ _ _ Shared00.fact269 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1202 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic2 _ _ fact1201 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp33)))
private theorem fact1203 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact634 fact1202 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1204 : TopologyByExample.SoberSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact633 fact1201 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1205 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic65 _ _ _ Shared03.fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1206 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  have _h2571 : Nonempty (sp65) := condition810
  have _h2572 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic44 _ _ _ _ _ fact400 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1207 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic64 _ _ _ fact1206 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1208 : ¬(TopologyByExample.BSpace (sp33)) :=
  have _h2577 : Nonempty (sp65) := condition810
  have _h2578 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ fact403 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1209 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic64 _ _ _ fact1208 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1210 : ¬(TopologyByExample.CSpace (sp33)) :=
  have _h2583 : Nonempty (sp65) := condition810
  have _h2584 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ fact402 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1211 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic64 _ _ _ fact1210 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1212 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic64 _ _ _ fact823 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1213 : CompactSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact645 fact825 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1214 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic64 _ _ _ fact827 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1215 : ¬(PrespectralSpace (sp12)) :=
  propLogic64 _ _ _ fact829 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1216 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic64 _ _ _ fact831 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1217 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic64 _ _ _ fact833 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1218 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic65 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1219 : ¬(Finite (sp12)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1220 : Countable (sp33) :=
  propLogic41 _ _ _ Shared00.fact259 Shared03.fact310 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1221 : Countable (sp12) :=
  propLogic66 _ _ _ Shared03.fact656 fact1220 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1222 : ¬(FirstCountableTopology (sp33)) :=
  have _h2609 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic29 _ _ Shared00.fact265 («conditional_rule.product-first-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1223 : ¬(FirstCountableTopology (sp12)) :=
  propLogic64 _ _ _ fact1222 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1224 : ¬(SecondCountableTopology (sp33)) :=
  have _h2614 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic29 _ _ Shared00.fact268 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1225 : ¬(SecondCountableTopology (sp12)) :=
  propLogic64 _ _ _ fact1224 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1226 : BaireSpace (sp12) :=
  propLogic66 _ _ _ Shared01.fact137 fact840 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1227 : T0Space (sp12) :=
  propLogic66 _ _ _ Shared03.fact619 fact842 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact1228 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2622 : Nonempty (sp65) := condition810
  have _h2623 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic46 _ _ _ Shared03.fact314 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1229 : ¬(T2Space (sp33)) :=
  have _h2626 : Nonempty (sp65) := condition810
  have _h2627 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact321 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1230 : ¬(AlexandrovDiscrete (sp33)) :=
  have _h2630 : Nonempty (sp65) := condition810
  have _h2631 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic43 _ _ _ fact398 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1231 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2634 : Nonempty (sp65) := condition810
  have _h2635 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact324 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1232 : ¬(Finite (sp33)) :=
  have _h2638 : Nonempty (sp65) := condition810
  have _h2639 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition319
  propLogic38 _ _ _ Shared03.fact312 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1233 : TopologyByExample.TDSpace (sp46) :=
  propLogic63 _ _ _ Shared00.fact270 Shared03.fact723 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1234 : T1Space (sp46) :=
  propLogic63 _ _ _ Shared00.fact260 Shared03.fact707 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1235 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic43 _ _ _ Shared00.fact266 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1236 : ¬(T2Space (sp46)) :=
  propLogic43 _ _ _ Shared00.fact273 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1237 : TopologyByExample.DSpace (sp46) :=
  propLogic63 _ _ _ Shared00.fact261 Shared03.fact708 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1238 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic63 _ _ _ Shared00.fact274 Shared02.fact1128 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1239 : TopologyByExample.SoberSpace (sp46) :=
  propLogic63 _ _ _ Shared00.fact269 Shared02.fact1124 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic43 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic43 _ _ _ fact400 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic43 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic43 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1244 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic43 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1245 : CompactSpace (sp46) :=
  propLogic63 _ _ _ Shared00.fact251 Shared03.fact690 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1246 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic43 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1247 : ¬(PrespectralSpace (sp46)) :=
  propLogic43 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1248 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact688 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1249 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic43 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic43 _ _ _ Shared00.fact275 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1251 : ¬(Finite (sp46)) :=
  propLogic43 _ _ _ fact422 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1252 : Countable (sp46) :=
  propLogic63 _ _ _ Shared00.fact259 Shared03.fact704 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1253 : ¬(FirstCountableTopology (sp46)) :=
  propLogic43 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1254 : ¬(SecondCountableTopology (sp46)) :=
  propLogic43 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1255 : BaireSpace (sp46) :=
  propLogic63 _ _ _ Shared00.fact248 Shared02.fact1111 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1256 : T0Space (sp46) :=
  propLogic63 _ _ _ Shared00.fact272 Shared03.fact726 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1257 : TopologyByExample.TDSpace (sp45) :=
  propLogic63 _ _ _ Shared00.fact270 Shared02.fact267 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(T1Space (sp45)) :=
  propLogic38 _ _ _ Shared03.fact898 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact876 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : ¬(T2Space (sp45)) :=
  propLogic38 _ _ _ Shared03.fact900 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact868 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact892 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact893 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic43 _ _ _ fact398 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic43 _ _ _ fact400 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic43 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic43 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic43 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : CompactSpace (sp45) :=
  propLogic63 _ _ _ Shared00.fact251 Shared03.fact938 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic43 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(PrespectralSpace (sp45)) :=
  propLogic43 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic63 _ _ _ Shared00.fact250 Shared02.fact252 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic43 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact904 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : ¬(Finite (sp45)) :=
  propLogic38 _ _ _ Shared03.fact870 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : Countable (sp45) :=
  propLogic63 _ _ _ Shared00.fact259 Shared03.fact910 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : ¬(FirstCountableTopology (sp45)) :=
  propLogic43 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1278 : ¬(SecondCountableTopology (sp45)) :=
  propLogic43 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : BaireSpace (sp45) :=
  propLogic63 _ _ _ Shared00.fact248 Shared03.fact840 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1280 : T0Space (sp45) :=
  propLogic63 _ _ _ Shared00.fact272 Shared03.fact891 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1281 : TopologyByExample.TDSpace (sp49) :=
  propLogic36 _ _ fact477 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1282 : ¬(T1Space (sp49)) :=
  have _h2740 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2743 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1284 : ¬(T2Space (sp49)) :=
  have _h2746 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1285 : TopologyByExample.DSpace (sp49) :=
  propLogic36 _ _ fact483 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1286 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic34 _ _ fact485 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1287 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic34 _ _ fact487 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1288 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic92 _ _ fact489 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1289 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic99 _ _ _ fact491 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1290 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic34 _ _ fact493 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1291 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic34 _ _ fact495 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1292 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic34 _ _ fact497 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1293 : CompactSpace (sp49) :=
  propLogic36 _ _ fact524 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1294 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic34 _ _ fact500 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1295 : ¬(PrespectralSpace (sp49)) :=
  propLogic34 _ _ fact502 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1296 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic36 _ _ fact504 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1297 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic34 _ _ fact506 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1298 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2775 : Nonempty (sp66) := condition479
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1299 : ¬(Finite (sp49)) :=
  propLogic34 _ _ fact509 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1300 : Countable (sp49) :=
  propLogic36 _ _ fact511 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1301 : ¬(FirstCountableTopology (sp49)) :=
  propLogic34 _ _ fact513 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1302 : ¬(SecondCountableTopology (sp49)) :=
  propLogic34 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1303 : BaireSpace (sp49) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1304 : T0Space (sp49) :=
  propLogic36 _ _ fact519 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1305 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1306 : ¬(T1Space (sp47)) :=
  propLogic54 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1307 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1308 : ¬(T2Space (sp47)) :=
  propLogic54 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1309 : TopologyByExample.DSpace (sp47) :=
  propLogic61 _ _ _ Shared03.fact632 Shared00.fact261 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1310 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic61 _ _ _ Shared03.fact634 Shared00.fact274 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1311 : TopologyByExample.SoberSpace (sp47) :=
  propLogic61 _ _ _ Shared03.fact633 Shared00.fact269 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1312 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic54 _ _ _ Shared03.fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1313 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic56 _ _ _ fact400 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1314 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1315 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic56 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1316 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic56 _ _ _ fact408 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1317 : CompactSpace (sp47) :=
  propLogic61 _ _ _ Shared03.fact645 Shared00.fact251 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1318 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic56 _ _ _ fact407 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1319 : ¬(PrespectralSpace (sp47)) :=
  propLogic56 _ _ _ fact412 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1320 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact860 Shared00.fact250 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic56 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1322 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic54 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1323 : ¬(Finite (sp47)) :=
  propLogic54 _ _ _ Shared03.fact660 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1324 : Countable (sp47) :=
  propLogic61 _ _ _ Shared03.fact656 Shared00.fact259 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1325 : ¬(FirstCountableTopology (sp47)) :=
  propLogic56 _ _ _ Shared00.fact265 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1326 : ¬(SecondCountableTopology (sp47)) :=
  propLogic56 _ _ _ Shared00.fact268 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1327 : BaireSpace (sp47) :=
  propLogic61 _ _ _ Shared01.fact137 Shared00.fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1328 : T0Space (sp47) :=
  propLogic61 _ _ _ Shared03.fact619 Shared00.fact272 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1329 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic56 _ _ _ Shared02.fact764 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1330 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic64 _ _ _ fact1329 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1331 : ¬(T1Space (sp10)) :=
  propLogic54 _ _ _ Shared03.fact338 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1332 : ¬(T1Space (sp1)) :=
  propLogic64 _ _ _ fact1331 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1333 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic54 _ _ _ Shared03.fact332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1334 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic64 _ _ _ fact1333 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1335 : ¬(T2Space (sp10)) :=
  propLogic54 _ _ _ Shared03.fact339 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1336 : ¬(T2Space (sp1)) :=
  propLogic64 _ _ _ fact1335 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1337 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic54 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1338 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic64 _ _ _ fact1337 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1339 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic54 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1340 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic64 _ _ _ fact1339 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1341 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic54 _ _ _ Shared03.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1342 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic64 _ _ _ fact1341 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic56 _ _ _ Shared02.fact740 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic64 _ _ _ fact1343 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1345 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic61 _ _ _ Shared03.fact333 Shared02.fact762 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1346 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact995 fact1345 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1347 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic56 _ _ _ Shared02.fact743 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic64 _ _ _ fact1347 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic65 _ _ _ Shared03.fact974 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1350 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic61 _ _ _ fact618 Shared02.fact756 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1351 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact986 fact1350 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1352 : CompactSpace (sp10) :=
  propLogic61 _ _ _ fact621 Shared02.fact753 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1353 : CompactSpace (sp1) :=
  propLogic66 _ _ _ Shared02.fact985 fact1352 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1354 : LocallyCompactSpace (sp10) :=
  propLogic61 _ _ _ fact617 Shared02.fact760 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1355 : LocallyCompactSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact985 fact1354 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1356 : ¬(PrespectralSpace (sp10)) :=
  propLogic56 _ _ _ Shared02.fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1357 : ¬(PrespectralSpace (sp1)) :=
  propLogic64 _ _ _ fact1356 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1358 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic56 _ _ _ Shared02.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1359 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic64 _ _ _ fact1358 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1360 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic56 _ _ _ Shared02.fact761 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1361 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic64 _ _ _ fact1360 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic54 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1363 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact1362 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1364 : ¬(Finite (sp10)) :=
  propLogic54 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1365 : ¬(Finite (sp1)) :=
  propLogic64 _ _ _ fact1364 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1366 : ¬(Countable (sp10)) :=
  propLogic54 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1367 : ¬(Countable (sp1)) :=
  propLogic64 _ _ _ fact1366 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1368 : FirstCountableTopology (sp10) :=
  propLogic61 _ _ _ Shared03.fact331 Shared02.fact759 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1369 : FirstCountableTopology (sp1) :=
  propLogic66 _ _ _ Shared03.fact992 fact1368 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1370 : ¬(SecondCountableTopology (sp10)) :=
  propLogic54 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1371 : ¬(SecondCountableTopology (sp1)) :=
  propLogic64 _ _ _ fact1370 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1372 : BaireSpace (sp10) :=
  propLogic61 _ _ _ fact779 Shared02.fact749 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1373 : BaireSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact977 fact1372 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1374 : T0Space (sp10) :=
  propLogic61 _ _ _ Shared03.fact334 Shared02.fact765 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1375 : T0Space (sp1) :=
  propLogic66 _ _ _ Shared03.fact1001 fact1374 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp10)))
private theorem fact1376 : TopologyByExample.CSpace (sp10) :=
  propLogic61 _ _ _ fact708 Shared02.fact750 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1377 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic56 _ _ _ fact653 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1378 : ¬(T1Space (sp11)) :=
  propLogic54 _ _ _ Shared02.fact469 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1379 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic54 _ _ _ Shared02.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1380 : ¬(T2Space (sp11)) :=
  propLogic54 _ _ _ Shared02.fact470 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1381 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic56 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1382 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic56 _ _ _ fact1381 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1383 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic56 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1384 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic56 _ _ _ fact1383 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1385 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic56 _ _ _ Shared03.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1386 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic56 _ _ _ fact1385 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic56 _ _ _ fact661 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1388 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic61 _ _ _ Shared03.fact1032 fact663 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1389 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic56 _ _ _ fact665 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1390 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic56 _ _ _ fact667 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1391 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic61 _ _ _ Shared03.fact863 fact669 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1392 : CompactSpace (sp11) :=
  propLogic61 _ _ _ Shared03.fact939 fact671 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1393 : LocallyCompactSpace (sp11) :=
  propLogic61 _ _ _ Shared03.fact862 fact673 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1394 : PrespectralSpace (sp11) :=
  propLogic61 _ _ _ Shared03.fact856 fact675 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1395 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic54 _ _ _ Shared03.fact847 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1396 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic54 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1397 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic54 _ _ _ Shared02.fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1398 : ¬(Finite (sp11)) :=
  propLogic54 _ _ _ Shared03.fact1025 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1399 : ¬(Countable (sp11)) :=
  propLogic56 _ _ _ fact683 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1400 : FirstCountableTopology (sp11) :=
  propLogic61 _ _ _ Shared03.fact873 fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1401 : ¬(SecondCountableTopology (sp11)) :=
  propLogic56 _ _ _ fact687 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1402 : BaireSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact977 fact779 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1403 : BaireSpace (sp11) :=
  propLogic61 _ _ _ Shared03.fact842 fact1402 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1404 : T0Space (sp11) :=
  propLogic61 _ _ _ Shared03.fact895 fact690 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp30)))
private theorem fact1405 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic56 _ _ _ Shared03.fact923 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : ¬(T1Space (sp15)) :=
  propLogic54 _ _ _ Shared03.fact338 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : ¬(T2Space (sp15)) :=
  propLogic54 _ _ _ Shared03.fact339 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1412 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic56 _ _ _ Shared01.fact573 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic61 _ _ _ Shared03.fact333 Shared01.fact595 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : TopologyByExample.BSpace (sp15) :=
  propLogic61 _ _ _ fact705 Shared01.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : TopologyByExample.CSpace (sp15) :=
  propLogic61 _ _ _ fact708 Shared01.fact577 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic61 _ _ _ fact618 Shared01.fact585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : CompactSpace (sp15) :=
  propLogic61 _ _ _ fact621 Shared01.fact580 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1418 : LocallyCompactSpace (sp15) :=
  propLogic61 _ _ _ fact617 Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1419 : PrespectralSpace (sp15) :=
  propLogic61 _ _ _ fact626 Shared01.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1420 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic56 _ _ _ Shared03.fact908 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic56 _ _ _ Shared01.fact594 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1422 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1423 : ¬(Finite (sp15)) :=
  propLogic54 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1424 : ¬(Countable (sp15)) :=
  propLogic54 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1425 : FirstCountableTopology (sp15) :=
  propLogic61 _ _ _ Shared03.fact331 Shared03.fact915 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1426 : ¬(SecondCountableTopology (sp15)) :=
  propLogic54 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : BaireSpace (sp15) :=
  propLogic61 _ _ _ fact779 Shared03.fact906 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : T0Space (sp15) :=
  propLogic61 _ _ _ Shared03.fact334 Shared03.fact925 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : TopologyByExample.TDSpace (sp42) :=
  propLogic61 _ _ _ Shared02.fact468 fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1430 : ¬(T1Space (sp42)) :=
  propLogic56 _ _ _ Shared03.fact338 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1431 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic56 _ _ _ Shared03.fact332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1432 : ¬(T2Space (sp42)) :=
  propLogic56 _ _ _ Shared03.fact339 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1433 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic56 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1434 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic56 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1435 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic56 _ _ _ Shared03.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1436 : AlexandrovDiscrete (sp42) :=
  propLogic61 _ _ _ Shared03.fact854 Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1437 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact1032 Shared03.fact333 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1438 : TopologyByExample.BSpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact855 fact705 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1439 : TopologyByExample.CSpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact883 fact708 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1440 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact863 fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1441 : CompactSpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact939 fact621 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1442 : LocallyCompactSpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact862 fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1443 : PrespectralSpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact856 fact626 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1444 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic54 _ _ _ Shared03.fact847 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1445 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic54 _ _ _ Shared03.fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1446 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic56 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1447 : ¬(Finite (sp42)) :=
  propLogic56 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1448 : ¬(Countable (sp42)) :=
  propLogic56 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1449 : FirstCountableTopology (sp42) :=
  propLogic61 _ _ _ Shared03.fact873 Shared03.fact331 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1450 : ¬(SecondCountableTopology (sp42)) :=
  propLogic56 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1451 : BaireSpace (sp42) :=
  propLogic61 _ _ _ Shared03.fact842 fact779 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1452 : T0Space (sp42) :=
  propLogic61 _ _ _ Shared03.fact895 Shared03.fact334 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1453 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic64 _ _ _ fact653 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1454 : ¬(T1Space (sp30)) :=
  propLogic56 _ _ _ Shared03.fact338 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1455 : ¬(T1Space (sp5)) :=
  propLogic64 _ _ _ fact1454 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic56 _ _ _ Shared03.fact332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1457 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic64 _ _ _ fact1456 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1458 : ¬(T2Space (sp30)) :=
  propLogic56 _ _ _ Shared03.fact339 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1459 : ¬(T2Space (sp5)) :=
  propLogic64 _ _ _ fact1458 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1460 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic64 _ _ _ fact1381 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1461 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic64 _ _ _ fact1383 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1462 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic64 _ _ _ fact1385 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1463 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic64 _ _ _ fact661 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1464 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic66 _ _ _ Shared01.fact1063 fact663 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1465 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic64 _ _ _ fact665 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1466 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic64 _ _ _ fact667 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1467 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic66 _ _ _ Shared02.fact755 fact669 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1468 : CompactSpace (sp5) :=
  propLogic66 _ _ _ Shared02.fact752 fact671 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1469 : LocallyCompactSpace (sp5) :=
  propLogic66 _ _ _ Shared02.fact745 fact673 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1470 : ¬(PrespectralSpace (sp5)) :=
  propLogic65 _ _ _ Shared02.fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1471 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic66 _ _ _ Shared01.fact1054 fact677 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1472 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic65 _ _ _ Shared01.fact1062 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1473 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic56 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact1473 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1475 : ¬(Finite (sp30)) :=
  propLogic56 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1476 : ¬(Finite (sp5)) :=
  propLogic64 _ _ _ fact1475 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1477 : ¬(Countable (sp5)) :=
  propLogic64 _ _ _ fact683 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1478 : FirstCountableTopology (sp5) :=
  propLogic66 _ _ _ Shared02.fact758 fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1479 : ¬(SecondCountableTopology (sp5)) :=
  propLogic64 _ _ _ fact687 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1480 : BaireSpace (sp5) :=
  propLogic66 _ _ _ Shared01.fact1053 fact1402 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1481 : T0Space (sp5) :=
  propLogic66 _ _ _ Shared02.fact735 fact690 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp30)))
private theorem fact1482 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic54 _ _ _ Shared02.fact763 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : ¬(T1Space (sp31)) :=
  propLogic56 _ _ _ Shared03.fact338 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1484 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : ¬(T2Space (sp31)) :=
  propLogic56 _ _ _ Shared03.fact339 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1486 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1487 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1488 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1489 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic54 _ _ _ Shared02.fact738 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1490 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic61 _ _ _ Shared01.fact1063 Shared03.fact333 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic54 _ _ _ Shared02.fact742 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1492 : TopologyByExample.CSpace (sp31) :=
  propLogic61 _ _ _ Shared02.fact744 fact708 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1493 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic61 _ _ _ Shared02.fact755 fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1494 : CompactSpace (sp31) :=
  propLogic61 _ _ _ Shared02.fact752 fact621 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1495 : LocallyCompactSpace (sp31) :=
  propLogic61 _ _ _ Shared02.fact745 fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1496 : ¬(PrespectralSpace (sp31)) :=
  propLogic54 _ _ _ Shared02.fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1497 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic61 _ _ _ Shared01.fact1054 Shared03.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1498 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic54 _ _ _ Shared01.fact1062 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1499 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1500 : ¬(Finite (sp31)) :=
  propLogic56 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1501 : ¬(Countable (sp31)) :=
  propLogic56 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1502 : FirstCountableTopology (sp31) :=
  propLogic61 _ _ _ Shared02.fact758 Shared03.fact331 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1503 : ¬(SecondCountableTopology (sp31)) :=
  propLogic56 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1504 : BaireSpace (sp31) :=
  propLogic61 _ _ _ Shared01.fact1053 fact779 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1505 : T0Space (sp31) :=
  propLogic61 _ _ _ Shared02.fact735 Shared03.fact334 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1506 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic54 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1507 : ¬(T1Space (sp35)) :=
  propLogic56 _ _ _ Shared03.fact338 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1508 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic56 _ _ _ Shared03.fact332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1509 : ¬(T2Space (sp35)) :=
  propLogic56 _ _ _ Shared03.fact339 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1510 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic56 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1511 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic56 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1512 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic56 _ _ _ Shared03.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1513 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic54 _ _ _ Shared03.fact345 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1514 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact364 Shared03.fact333 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1515 : TopologyByExample.BSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact346 fact705 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1516 : TopologyByExample.CSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact347 fact708 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1517 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact356 fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1518 : CompactSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact354 fact621 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1519 : LocallyCompactSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact348 fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1520 : PrespectralSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact355 fact626 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1521 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact353 Shared03.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1522 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic54 _ _ _ Shared03.fact363 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1523 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic56 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1524 : ¬(Finite (sp35)) :=
  propLogic56 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1525 : ¬(Countable (sp35)) :=
  propLogic56 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1526 : FirstCountableTopology (sp35) :=
  propLogic61 _ _ _ Shared03.fact358 Shared03.fact331 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1527 : ¬(SecondCountableTopology (sp35)) :=
  propLogic56 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1528 : BaireSpace (sp35) :=
  propLogic61 _ _ _ Shared03.fact352 fact779 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1529 : T0Space (sp35) :=
  propLogic61 _ _ _ Shared03.fact342 Shared03.fact334 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1530 : TopologyByExample.TDSpace (sp24) :=
  propLogic36 _ _ fact646 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1531 : Nonempty (sp50) := by
  have h3243 : Nonempty (CofiniteTopology ℕ) := condition602
  let : Nonempty (CofiniteTopology ℕ) := h3243
  have h3244 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition603
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h3244
  have h3242 : Nonempty (sp50) := inferInstance
  exact h3242
private theorem fact1532 : ¬(T1Space (sp24)) :=
  have _h3245 : Nonempty (sp50) := condition1531
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1533 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3248 : Nonempty (sp50) := condition1531
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1534 : ¬(T2Space (sp24)) :=
  have _h3251 : Nonempty (sp50) := condition1531
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1535 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic34 _ _ fact604 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1536 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic34 _ _ fact606 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1537 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic34 _ _ fact608 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1538 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic92 _ _ fact650 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1539 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic99 _ _ _ fact611 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1540 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic34 _ _ fact613 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1541 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic34 _ _ fact615 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1542 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic36 _ _ fact619 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1543 : CompactSpace (sp24) :=
  propLogic36 _ _ fact622 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1544 : LocallyCompactSpace (sp24) :=
  propLogic36 _ _ fact624 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1545 : PrespectralSpace (sp24) :=
  propLogic36 _ _ fact627 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1546 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic36 _ _ fact630 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1547 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic36 _ _ fact629 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1548 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3280 : Nonempty (sp50) := condition1531
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1549 : ¬(Finite (sp24)) :=
  propLogic34 _ _ fact652 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1550 : ¬(Countable (sp24)) :=
  propLogic34 _ _ fact635 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1551 : FirstCountableTopology (sp24) :=
  propLogic36 _ _ fact637 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1552 : ¬(SecondCountableTopology (sp24)) :=
  propLogic34 _ _ fact639 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1553 : BaireSpace (sp24) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1554 : T0Space (sp24) :=
  propLogic36 _ _ fact643 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1555 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1556 : ¬(T1Space (sp38)) :=
  propLogic43 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1558 : ¬(T2Space (sp38)) :=
  propLogic43 _ _ _ Shared03.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1559 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1560 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1561 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1562 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic43 _ _ _ Shared03.fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1563 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic63 _ _ _ Shared01.fact148 Shared03.fact333 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1564 : TopologyByExample.BSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact629 fact705 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1565 : TopologyByExample.CSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact630 fact708 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1566 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact650 fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1567 : CompactSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact645 fact621 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1568 : LocallyCompactSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact631 fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1569 : PrespectralSpace (sp38) :=
  propLogic63 _ _ _ Shared02.fact485 fact626 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1570 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic63 _ _ _ Shared02.fact860 Shared03.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1571 : TopologicalSpace.NoetherianSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact644 Shared03.fact326 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1572 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic43 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1573 : ¬(Finite (sp38)) :=
  propLogic43 _ _ _ Shared03.fact660 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1574 : ¬(Countable (sp38)) :=
  propLogic38 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1575 : FirstCountableTopology (sp38) :=
  propLogic63 _ _ _ Shared03.fact658 Shared03.fact331 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1576 : ¬(SecondCountableTopology (sp38)) :=
  propLogic38 _ _ _ Shared03.fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1577 : BaireSpace (sp38) :=
  propLogic63 _ _ _ Shared01.fact137 fact779 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1578 : T0Space (sp38) :=
  propLogic63 _ _ _ Shared03.fact619 Shared03.fact334 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1579 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ Shared03.fact79 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1580 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic43 _ _ _ fact1579 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1581 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ Shared03.fact741 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1582 : ¬(T1Space (sp22)) :=
  propLogic43 _ _ _ fact1581 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1583 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1584 : ¬(T2Space (sp22)) :=
  propLogic38 _ _ _ Shared03.fact731 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1585 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ Shared03.fact61 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1586 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic43 _ _ _ fact1585 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1587 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact713 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1588 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact721 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic38 _ _ _ Shared03.fact678 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1590 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact717 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1591 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact683 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1592 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact682 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1593 : RegularSpace (OnePoint ℕ) :=
  propLogic103 _ _ _ _ Shared03.fact93 Shared03.fact114 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact1594 : CompactSpace (OnePoint ℕ) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1595 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact1594 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1596 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic41 _ _ _ fact1593 fact1595 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1597 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1596 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint ℕ)))
private theorem fact1598 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1597 Shared03.fact101 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1599 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ fact1598 Shared03.fact57 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1600 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic63 _ _ _ fact1599 Shared03.fact700 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1601 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ Shared03.fact97 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1602 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic43 _ _ _ fact1601 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(CompactSpace (sp22)) :=
  propLogic43 _ _ _ fact1602 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1604 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1596 Shared03.fact99 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1605 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ fact1604 Shared03.fact56 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1606 : LocallyCompactSpace (sp22) :=
  propLogic63 _ _ _ fact1605 Shared03.fact699 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1607 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ Shared03.fact44 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1608 : ¬(PrespectralSpace (sp22)) :=
  propLogic43 _ _ _ fact1607 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1609 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic24 _ _ _ _ _ _ _ _ _ _ Shared03.fact93 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1610 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1609 Shared03.fact95 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1611 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ fact1610 Shared03.fact50 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1612 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic63 _ _ _ fact1611 Shared02.fact316 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ Shared03.fact109 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1614 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic43 _ _ _ fact1613 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic43 _ _ _ fact1614 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact735 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1617 : ¬(Finite (sp22)) :=
  propLogic38 _ _ _ Shared02.fact326 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1618 : Countable (OnePoint ℕ) :=
  propLogic28 _ _ Shared03.fact102 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact1619 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1618 Shared03.fact102 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1620 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ fact1619 Shared03.fact59 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1621 : Countable (sp22) :=
  propLogic63 _ _ _ fact1620 Shared03.fact705 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1622 : ¬(FirstCountableTopology (sp22)) :=
  propLogic38 _ _ _ Shared03.fact677 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1623 : ¬(SecondCountableTopology (sp22)) :=
  propLogic38 _ _ _ Shared03.fact719 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1624 : ¬(BaireSpace (sp22)) :=
  propLogic38 _ _ _ Shared03.fact685 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1625 : T0Space (OnePoint ℕ) :=
  propLogic28 _ _ Shared03.fact112 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact1626 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1625 Shared03.fact112 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1627 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ fact1626 Shared03.fact63 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1628 : T0Space (sp22) :=
  propLogic63 _ _ _ fact1627 Shared03.fact727 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1629 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic43 _ _ _ fact1579 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1630 : ¬(T1Space (sp44)) :=
  propLogic43 _ _ _ fact1581 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1631 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact497 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1632 : ¬(T2Space (sp44)) :=
  propLogic38 _ _ _ Shared03.fact510 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1633 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic43 _ _ _ fact1585 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1634 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact468 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1635 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact469 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1636 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic38 _ _ _ Shared03.fact463 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1637 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact502 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1638 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact471 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1639 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact470 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1640 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic63 _ _ _ fact1599 Shared03.fact486 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1641 : ¬(CompactSpace (sp44)) :=
  propLogic43 _ _ _ fact1602 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1642 : LocallyCompactSpace (sp44) :=
  propLogic63 _ _ _ fact1605 Shared03.fact485 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1643 : ¬(PrespectralSpace (sp44)) :=
  propLogic43 _ _ _ fact1607 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1644 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic63 _ _ _ fact1611 Shared01.fact91 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1645 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ _ fact1614 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1646 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact514 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1647 : ¬(Finite (sp44)) :=
  propLogic38 _ _ _ Shared03.fact492 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : Countable (sp44) :=
  propLogic63 _ _ _ fact1620 Shared03.fact473 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1649 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3487 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3486 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic104 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact102 Shared03.fact86 h3487
    exact h3486
private theorem fact1650 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic28 _ _ Shared03.fact104 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1651 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3490 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3485 : FirstCountableTopology (OnePoint ℕ) := propLogic7 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1649 fact1650 h3490
    exact h3485
private theorem fact1652 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1651 Shared03.fact108 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1653 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ fact1652 Shared03.fact68 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1654 : FirstCountableTopology (sp44) :=
  propLogic63 _ _ _ fact1653 Shared03.fact495 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1655 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic105 _ _ _ _ _ _ _ _ Shared03.fact86 Shared03.fact102 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1656 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2 _ _ fact1655 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1657 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1656 Shared03.fact107 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1658 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic63 _ _ _ fact1657 Shared03.fact67 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1659 : SecondCountableTopology (sp44) :=
  propLogic63 _ _ _ fact1658 Shared03.fact494 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1660 : ¬(BaireSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact476 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : T0Space (sp44) :=
  propLogic63 _ _ _ fact1627 Shared03.fact507 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1662 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact80 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1663 : ¬(T1Space (sp29)) :=
  propLogic54 _ _ _ Shared03.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1664 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact71 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1665 : ¬(T2Space (sp29)) :=
  propLogic54 _ _ _ Shared03.fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1666 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact62 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1667 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact84 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1668 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1669 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic54 _ _ _ Shared03.fact47 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1670 : T1Space (OnePoint ℕ) :=
  propLogic28 _ _ Shared03.fact105 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1671 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1670 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1672 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic92 _ _ Shared03.fact97 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1673 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic14 _ _ _ fact1670 fact1672 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1674 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1671 fact1673 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1675 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic124 _ _ _ fact1674 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1676 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic56 _ _ _ fact1675 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1677 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact48 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1678 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic11 _ _ _ fact1671 fact1673 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1679 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic124 _ _ _ fact1678 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1680 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic56 _ _ _ fact1679 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1681 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic61 _ _ _ Shared03.fact58 fact1598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1682 : ¬(CompactSpace (sp29)) :=
  propLogic56 _ _ _ fact1601 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1683 : LocallyCompactSpace (sp29) :=
  propLogic61 _ _ _ Shared03.fact72 fact1604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1684 : ¬(PrespectralSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact54 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1685 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic61 _ _ _ Shared03.fact51 fact1610 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1686 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1687 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic54 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1688 : ¬(Finite (sp29)) :=
  propLogic54 _ _ _ Shared03.fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1689 : Countable (sp29) :=
  propLogic61 _ _ _ Shared03.fact60 fact1619 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1690 : FirstCountableTopology (sp29) :=
  propLogic61 _ _ _ Shared03.fact69 fact1652 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1691 : SecondCountableTopology (sp29) :=
  propLogic61 _ _ _ Shared03.fact75 fact1657 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1692 : BaireSpace (OnePoint ℕ) :=
  propLogic23 _ _ Shared03.fact91 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1693 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic122 _ _ _ fact1692 Shared03.fact91 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1694 : BaireSpace (sp29) :=
  propLogic61 _ _ _ Shared03.fact49 fact1693 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1695 : T0Space (sp29) :=
  propLogic61 _ _ _ Shared03.fact81 fact1626 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1696 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact80 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1697 : ¬(T1Space (sp34)) :=
  propLogic54 _ _ _ Shared03.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1698 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact71 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1699 : ¬(T2Space (sp34)) :=
  propLogic54 _ _ _ Shared03.fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1700 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact62 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1701 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact84 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1702 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1703 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic54 _ _ _ Shared03.fact47 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1704 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic56 _ _ _ fact1674 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1705 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact48 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1706 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic56 _ _ _ fact1678 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1707 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic61 _ _ _ Shared03.fact58 fact1597 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1708 : CompactSpace (sp34) :=
  propLogic61 _ _ _ Shared03.fact53 fact1594 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1709 : LocallyCompactSpace (sp34) :=
  propLogic61 _ _ _ Shared03.fact72 fact1596 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1710 : ¬(PrespectralSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact54 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1711 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic61 _ _ _ Shared03.fact51 fact1609 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1712 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1713 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic54 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1714 : ¬(Finite (sp34)) :=
  propLogic54 _ _ _ Shared03.fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1715 : Countable (sp34) :=
  propLogic61 _ _ _ Shared03.fact60 fact1618 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1716 : FirstCountableTopology (sp34) :=
  propLogic61 _ _ _ Shared03.fact69 fact1651 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1717 : SecondCountableTopology (sp34) :=
  propLogic61 _ _ _ Shared03.fact75 fact1656 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1718 : BaireSpace (sp34) :=
  propLogic61 _ _ _ Shared03.fact49 fact1692 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1719 : T0Space (sp34) :=
  propLogic61 _ _ _ Shared03.fact81 fact1625 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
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
theorem witness21 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact72, fact73, fact77, fact79, fact81, fact84, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208 : Nat).testBit i.val) :=
  Core.mk_realises 4208 (dec_false fact72) (dec_false fact73) (dec_false fact77) (dec_false fact79) (dec_true fact81) (dec_true fact84) (dec_true fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_true fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact119, realises21⟩
-- 10001110000010000000000: open-extension(product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact121, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4209 : Nat).testBit i.val) :=
  Core.mk_realises 4209 (dec_true fact121) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact145, realises22⟩
-- 11001110000010000000000: product(opc-rationals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact120, fact146, fact76, fact78, fact80, fact83, fact82, fact86, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true fact120) (dec_true fact146) (dec_false fact76) (dec_false fact78) (dec_true fact80) (dec_true fact83) (dec_true fact82) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_true fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact118, realises23⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact161, fact162, fact163, fact164, fact166, fact167, fact169, fact170, fact172, fact173, fact174, fact175, fact176, fact178, fact180, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact148) (dec_true fact150) (dec_false fact152) (dec_false fact154) (dec_true fact156) (dec_true fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_false fact170) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact178) (dec_false fact180) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact184, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact185, fact186, fact188, fact189, fact190, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact185) (dec_true fact186) (dec_true fact188) (dec_false fact189) (dec_true fact190) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact211, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact235, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact259, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact283, realises83⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact307, realises147⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact308, fact309, fact310, fact311, fact313, fact316, fact317, fact318, fact321, fact323, fact325, fact327, fact329, fact331, fact333, fact335, fact337, fact338, fact339, fact341, fact343, fact345, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact313) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_false fact321) (dec_false fact323) (dec_false fact325) (dec_false fact327) (dec_true fact329) (dec_false fact331) (dec_false fact333) (dec_false fact335) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact341) (dec_false fact343) (dec_false fact345) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact349, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact350, fact351, fact352, fact353, fact312, fact315, fact314, fact354, fact320, fact322, fact324, fact326, fact328, fact330, fact332, fact334, fact336, fact355, fact356, fact340, fact342, fact344, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact312) (dec_true fact315) (dec_true fact314) (dec_false fact354) (dec_false fact320) (dec_false fact322) (dec_false fact324) (dec_false fact326) (dec_true fact328) (dec_false fact330) (dec_false fact332) (dec_false fact334) (dec_false fact336) (dec_false fact355) (dec_false fact356) (dec_true fact340) (dec_false fact342) (dec_false fact344) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact348, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact380, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact381, fact382, fact383, fact384, fact165, fact385, fact168, fact386, fact171, fact387, fact388, fact389, fact390, fact177, fact179, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact147) (dec_true fact149) (dec_false fact151) (dec_false fact153) (dec_true fact155) (dec_true fact157) (dec_false fact159) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact165) (dec_false fact385) (dec_false fact168) (dec_false fact386) (dec_true fact171) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact177) (dec_false fact179) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact183, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact399, fact401, fact404, fact405, fact409, fact410, fact411, fact413, fact414, fact418, fact419, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_true fact396) (dec_true fact397) (dec_false fact399) (dec_false fact401) (dec_false fact404) (dec_false fact405) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact413) (dec_true fact414) (dec_false fact418) (dec_false fact419) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact428, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_false fact432) (dec_true fact433) (dec_true fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact452, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact476, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact478, fact480, fact481, fact482, fact484, fact486, fact488, fact490, fact492, fact494, fact496, fact498, fact499, fact501, fact503, fact505, fact507, fact508, fact510, fact512, fact514, fact516, fact518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact478) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact484) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact498) (dec_true fact499) (dec_false fact501) (dec_false fact503) (dec_true fact505) (dec_false fact507) (dec_false fact508) (dec_false fact510) (dec_true fact512) (dec_false fact514) (dec_false fact516) (dec_false fact518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact520, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact477, fact521, fact522, fact523, fact483, fact485, fact487, fact489, fact491, fact493, fact495, fact497, fact524, fact500, fact502, fact504, fact506, fact525, fact509, fact511, fact513, fact515, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact477) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_true fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_true fact524) (dec_false fact500) (dec_false fact502) (dec_true fact504) (dec_false fact506) (dec_false fact525) (dec_false fact509) (dec_true fact511) (dec_false fact513) (dec_false fact515) (dec_false fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact519, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_true fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_true fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact549, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_true fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact573, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_true fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact597, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared01.fact209, Shared01.fact201, fact187, Shared01.fact213, Shared01.fact202, fact191, Shared01.fact199, Shared01.fact178, Shared01.fact210, Shared01.fact182, Shared01.fact181, Shared01.fact200, Shared01.fact194, Shared01.fact195, Shared01.fact196, fact202, Shared01.fact208, Shared01.fact214, Shared01.fact205, Shared01.fact179, Shared01.fact177, Shared01.fact180, Shared01.fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared01.fact209) (dec_true Shared01.fact201) (dec_true fact187) (dec_false Shared01.fact213) (dec_true Shared01.fact202) (dec_true fact191) (dec_true Shared01.fact199) (dec_false Shared01.fact178) (dec_false Shared01.fact210) (dec_false Shared01.fact182) (dec_false Shared01.fact181) (dec_false Shared01.fact200) (dec_true Shared01.fact194) (dec_false Shared01.fact195) (dec_false Shared01.fact196) (dec_true fact202) (dec_false Shared01.fact208) (dec_false Shared01.fact214) (dec_false Shared01.fact205) (dec_true Shared01.fact179) (dec_false Shared01.fact177) (dec_false Shared01.fact180) (dec_false Shared01.fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared01.fact212, realises192⟩
-- 00000000000111111000100: sum(nat-top-scott, product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness315 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact598, fact599, fact600, fact601, fact605, fact607, fact609, fact610, fact612, fact614, fact616, fact620, fact623, fact625, fact628, fact631, fact632, fact633, fact634, fact636, fact638, fact640, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises315 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  Core.mk_realises 1177600 (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact605) (dec_false fact607) (dec_false fact609) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_true fact620) (dec_true fact623) (dec_true fact625) (dec_true fact628) (dec_true fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact636) (dec_true fact638) (dec_false fact640) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact644, realises315⟩
-- 10000000000111111000100: product(cofinite-naturals, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness316 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact646, fact647, fact648, fact649, fact604, fact606, fact608, fact650, fact611, fact613, fact615, fact619, fact622, fact624, fact627, fact630, fact629, fact651, fact652, fact635, fact637, fact639, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises316 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  Core.mk_realises 1177601 (dec_true fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_false fact650) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_true fact619) (dec_true fact622) (dec_true fact624) (dec_true fact627) (dec_true fact630) (dec_true fact629) (dec_false fact651) (dec_false fact652) (dec_false fact635) (dec_true fact637) (dec_false fact639) (dec_false fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact643, realises316⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact662, fact664, fact666, fact668, fact670, fact672, fact674, fact676, fact678, fact680, fact681, fact682, fact684, fact686, fact688, fact689⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact662) (dec_true fact664) (dec_false fact666) (dec_false fact668) (dec_true fact670) (dec_true fact672) (dec_true fact674) (dec_true fact676) (dec_true fact678) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact684) (dec_true fact686) (dec_false fact688) (dec_false fact689)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact691, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact692, fact693, fact694, fact695, fact697, fact699, fact701, fact702, fact704, fact707, fact710, fact712, fact714, fact716, fact718, fact720, fact722, fact723, fact724, fact726, fact728, fact730, fact732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact697) (dec_false fact699) (dec_false fact701) (dec_false fact702) (dec_true fact704) (dec_true fact707) (dec_true fact710) (dec_true fact712) (dec_true fact714) (dec_true fact716) (dec_true fact718) (dec_true fact720) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact726) (dec_true fact728) (dec_false fact730) (dec_false fact732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact734, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact735, fact736, fact737, fact738, fact696, fact698, fact700, fact739, fact703, fact706, fact709, fact711, fact713, fact715, fact717, fact719, fact721, fact740, fact741, fact725, fact727, fact729, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact696) (dec_false fact698) (dec_false fact700) (dec_true fact739) (dec_true fact703) (dec_true fact706) (dec_true fact709) (dec_true fact711) (dec_true fact713) (dec_true fact715) (dec_true fact717) (dec_true fact719) (dec_true fact721) (dec_false fact740) (dec_false fact741) (dec_false fact725) (dec_true fact727) (dec_false fact729) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact733, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact743, fact744, fact745, fact746, fact748, fact750, fact752, fact754, fact756, fact758, fact760, fact762, fact764, fact766, fact768, fact769, fact770, fact771, fact772, fact774, fact776, fact778, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact748) (dec_false fact750) (dec_false fact752) (dec_false fact754) (dec_true fact756) (dec_false fact758) (dec_false fact760) (dec_false fact762) (dec_false fact764) (dec_false fact766) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact774) (dec_false fact776) (dec_false fact778) (dec_true fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact783, realises510⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact807, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact809, fact812, fact813, fact814, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact824, fact826, fact828, fact830, fact832, fact834, fact835, fact836, fact837, fact838, fact839, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact809) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact824) (dec_true fact826) (dec_false fact828) (dec_false fact830) (dec_false fact832) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact843, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact845, fact847, fact848, fact849, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact859, fact861, fact863, fact865, fact867, fact869, fact870, fact871, fact872, fact873, fact874, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact845) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact859) (dec_true fact861) (dec_false fact863) (dec_false fact865) (dec_false fact867) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact878, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact879, fact880, fact882, fact884, fact885, fact888, fact889, fact891, fact893, fact895, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact905, fact907, fact909, fact911, fact913, fact914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact879) (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_true fact885) (dec_true fact888) (dec_true fact889) (dec_false fact891) (dec_false fact893) (dec_false fact895) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact905) (dec_false fact907) (dec_false fact909) (dec_false fact911) (dec_false fact913) (dec_true fact914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact915, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact844, fact846, fact881, fact883, fact850, fact887, fact886, fact890, fact892, fact894, fact896, fact858, fact860, fact862, fact864, fact866, fact868, fact904, fact906, fact908, fact910, fact912, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact844) (dec_true fact846) (dec_false fact881) (dec_false fact883) (dec_true fact850) (dec_true fact887) (dec_true fact886) (dec_false fact890) (dec_false fact892) (dec_false fact894) (dec_false fact896) (dec_false fact858) (dec_true fact860) (dec_false fact862) (dec_false fact864) (dec_false fact866) (dec_false fact868) (dec_false fact904) (dec_false fact906) (dec_false fact908) (dec_false fact910) (dec_false fact912) (dec_true fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact877, realises522⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact916, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact916) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact941, realises523⟩
-- 00000000101111000000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness550 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises550 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  Core.mk_realises 4209920 (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_true fact952) (dec_true fact953) (dec_true fact954) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow550 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact965, realises550⟩
-- 00001110101111000000001: sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness551 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨Shared00.fact1073, Shared00.fact1079, Shared00.fact1064, Shared00.fact1082, Shared00.fact1056, Shared00.fact1084, Shared00.fact1070, Shared00.fact1037, Shared00.fact1068, Shared00.fact1038, Shared00.fact1048, Shared00.fact1054, fact966, Shared00.fact1066, Shared00.fact1051, Shared00.fact1050, fact967, Shared00.fact1088, fact968, fact969, Shared00.fact1058, fact970, Shared00.fact1046⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises551 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  Core.mk_realises 4210032 (dec_false Shared00.fact1073) (dec_false Shared00.fact1079) (dec_false Shared00.fact1064) (dec_false Shared00.fact1082) (dec_true Shared00.fact1056) (dec_true Shared00.fact1084) (dec_true Shared00.fact1070) (dec_false Shared00.fact1037) (dec_true Shared00.fact1068) (dec_false Shared00.fact1038) (dec_true Shared00.fact1048) (dec_true Shared00.fact1054) (dec_true fact966) (dec_true Shared00.fact1066) (dec_false Shared00.fact1051) (dec_false Shared00.fact1050) (dec_false fact967) (dec_false Shared00.fact1088) (dec_false fact968) (dec_false fact969) (dec_false Shared00.fact1058) (dec_false fact970) (dec_true Shared00.fact1046)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow551 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, Shared00.fact1076, realises551⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact994, realises589⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact742, fact995, fact996, fact997, fact747, fact749, fact751, fact753, fact755, fact757, fact759, fact761, fact763, fact765, fact767, fact998, fact999, fact1000, fact1001, fact773, fact775, fact777, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false fact742) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact747) (dec_false fact749) (dec_false fact751) (dec_false fact753) (dec_true fact755) (dec_false fact757) (dec_false fact759) (dec_false fact761) (dec_false fact763) (dec_false fact765) (dec_false fact767) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact773) (dec_false fact775) (dec_false fact777) (dec_true fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact782, realises592⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014) (dec_false fact1015) (dec_false fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1025, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1049, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_true fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1073, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_true fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1097, realises604⟩
-- 00000000100010010000001: open-extension(sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness606 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1098, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises606 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  Core.mk_realises 4231424 (dec_false fact1098) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow606 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1122, realises606⟩
-- 00000000101111010000001: sum(unit-interval-scott, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness633 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises633 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  Core.mk_realises 4242688 (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_true fact1133) (dec_true fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow633 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1146, realises633⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1170, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1171, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1171) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1195, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1203, fact1204, fact1205, fact1207, fact1209, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1221, fact1223, fact1225, fact1226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_true fact1203) (dec_true fact1204) (dec_false fact1205) (dec_false fact1207) (dec_false fact1209) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1221) (dec_false fact1223) (dec_false fact1225) (dec_true fact1226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1227, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact808, fact811, fact1228, fact1229, fact815, fact1202, fact1201, fact1230, fact1206, fact1208, fact1210, fact823, fact825, fact827, fact829, fact831, fact833, fact1231, fact1232, fact1220, fact1222, fact1224, fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact808) (dec_false fact811) (dec_false fact1228) (dec_false fact1229) (dec_true fact815) (dec_true fact1202) (dec_true fact1201) (dec_false fact1230) (dec_false fact1206) (dec_false fact1208) (dec_false fact1210) (dec_false fact823) (dec_true fact825) (dec_false fact827) (dec_false fact829) (dec_false fact831) (dec_false fact833) (dec_false fact1231) (dec_false fact1232) (dec_true fact1220) (dec_false fact1222) (dec_false fact1224) (dec_true fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact842, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_true fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1256, realises692⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1280, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1304, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_true fact1310) (dec_true fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1328, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared00.fact270, Shared00.fact260, Shared00.fact266, Shared00.fact273, Shared00.fact261, Shared00.fact274, Shared00.fact269, fact398, fact400, fact403, fact402, fact408, Shared00.fact251, fact407, fact412, Shared00.fact250, fact417, Shared00.fact275, fact422, Shared00.fact259, Shared00.fact265, Shared00.fact268, Shared00.fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared00.fact270) (dec_true Shared00.fact260) (dec_false Shared00.fact266) (dec_false Shared00.fact273) (dec_true Shared00.fact261) (dec_true Shared00.fact274) (dec_true Shared00.fact269) (dec_false fact398) (dec_false fact400) (dec_false fact403) (dec_false fact402) (dec_false fact408) (dec_true Shared00.fact251) (dec_false fact407) (dec_false fact412) (dec_true Shared00.fact250) (dec_false fact417) (dec_false Shared00.fact275) (dec_false fact422) (dec_true Shared00.fact259) (dec_false Shared00.fact265) (dec_false Shared00.fact268) (dec_true Shared00.fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared00.fact272, realises724⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1330, fact1332, fact1334, fact1336, fact1338, fact1340, fact1342, fact1344, fact1346, fact1348, fact1349, fact1351, fact1353, fact1355, fact1357, fact1359, fact1361, fact1363, fact1365, fact1367, fact1369, fact1371, fact1373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1330) (dec_false fact1332) (dec_false fact1334) (dec_false fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1342) (dec_false fact1344) (dec_true fact1346) (dec_false fact1348) (dec_false fact1349) (dec_true fact1351) (dec_true fact1353) (dec_true fact1355) (dec_false fact1357) (dec_false fact1359) (dec_false fact1361) (dec_false fact1363) (dec_false fact1365) (dec_false fact1367) (dec_true fact1369) (dec_false fact1371) (dec_true fact1373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1375, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1329, fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1347, fact1376, fact1350, fact1352, fact1354, fact1356, fact1358, fact1360, fact1362, fact1364, fact1366, fact1368, fact1370, fact1372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1329) (dec_false fact1331) (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_false fact1343) (dec_true fact1345) (dec_false fact1347) (dec_true fact1376) (dec_true fact1350) (dec_true fact1352) (dec_true fact1354) (dec_false fact1356) (dec_false fact1358) (dec_false fact1360) (dec_false fact1362) (dec_false fact1364) (dec_false fact1366) (dec_true fact1368) (dec_false fact1370) (dec_true fact1372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1374, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1377, fact1378, fact1379, fact1380, fact1382, fact1384, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_false fact1401) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1404, realises802⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_true fact1427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1428, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_true fact1451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1452, realises808⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1453, fact1455, fact1457, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1474, fact1476, fact1477, fact1478, fact1479, fact1480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1453) (dec_false fact1455) (dec_false fact1457) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_false fact1474) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_true fact1480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1481, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_false fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1503) (dec_true fact1504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1505, realises847⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_true fact1528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1529, realises873⟩
-- 10000000000111111000101: closed-extension(product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness878 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1530, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises878 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  Core.mk_realises 5371905 (dec_true fact1530) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_true fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow878 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1554, realises878⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact653, fact1454, fact1456, fact1458, fact1381, fact1383, fact1385, fact661, fact663, fact665, fact667, fact669, fact671, fact673, fact675, fact677, fact679, fact1473, fact1475, fact683, fact685, fact687, fact1402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact653) (dec_false fact1454) (dec_false fact1456) (dec_false fact1458) (dec_false fact1381) (dec_false fact1383) (dec_false fact1385) (dec_false fact661) (dec_true fact663) (dec_false fact665) (dec_false fact667) (dec_true fact669) (dec_true fact671) (dec_true fact673) (dec_true fact675) (dec_true fact677) (dec_true fact679) (dec_false fact1473) (dec_false fact1475) (dec_false fact683) (dec_true fact685) (dec_false fact687) (dec_true fact1402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact690, realises879⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_false fact1576) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1578, realises882⟩
-- 10000001111111111000101: omega-one-two-copies-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness883 : (TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := ⟨fact645, Shared03.fact338, Shared03.fact332, Shared03.fact339, Shared03.fact329, Shared03.fact336, Shared03.fact337, Shared03.fact325, Shared03.fact333, fact705, fact708, fact618, fact621, fact617, fact626, Shared03.fact327, Shared03.fact326, Shared03.fact341, Shared03.fact330, Shared03.fact328, Shared03.fact331, Shared03.fact335, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises883 : Core.studyRow (TopologyByExample.OmegaOneTwoCopiesAlexSpace) = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  Core.mk_realises 5373825 (dec_true fact645) (dec_false Shared03.fact338) (dec_false Shared03.fact332) (dec_false Shared03.fact339) (dec_false Shared03.fact329) (dec_false Shared03.fact336) (dec_false Shared03.fact337) (dec_true Shared03.fact325) (dec_true Shared03.fact333) (dec_true fact705) (dec_true fact708) (dec_true fact618) (dec_true fact621) (dec_true fact617) (dec_true fact626) (dec_true Shared03.fact327) (dec_true Shared03.fact326) (dec_false Shared03.fact341) (dec_false Shared03.fact330) (dec_false Shared03.fact328) (dec_true Shared03.fact331) (dec_false Shared03.fact335) (dec_true fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow883 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneTwoCopiesAlexSpace), inferInstance, Shared03.fact334, realises883⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1580, fact1582, fact1583, fact1584, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1600, fact1603, fact1606, fact1608, fact1612, fact1615, fact1616, fact1617, fact1621, fact1622, fact1623, fact1624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false fact1580) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1600) (dec_false fact1603) (dec_true fact1606) (dec_false fact1608) (dec_true fact1612) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1628, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1654, fact1659, fact1660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_false fact1641) (dec_true fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_true fact1654) (dec_true fact1659) (dec_false fact1660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1661, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1676, fact1677, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1676) (dec_false fact1677) (dec_false fact1680) (dec_true fact1681) (dec_false fact1682) (dec_true fact1683) (dec_false fact1684) (dec_true fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1695, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_false fact1710) (dec_true fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1719, realises1132⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
