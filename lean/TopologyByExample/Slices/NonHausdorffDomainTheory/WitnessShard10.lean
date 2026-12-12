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
private noncomputable abbrev sp2 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp5 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp7 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp9 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp10 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp11 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp12 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp13 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp14 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp16 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp17 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp23 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp25 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp26 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp28 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp30 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp31 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp32 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp33 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp36 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp37 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp38 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp39 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp40 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp41 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp42 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp43 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp44 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp46 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp47 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp48 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp49 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := (CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp54 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp55 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp57 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp59 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp60 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp62 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp64 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp65 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp39) :=
  propLogic76 _ _ _ Shared03.fact351 Shared00.fact622 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1 : ¬(T1Space (sp39)) :=
  propLogic77 _ _ _ Shared00.fact625 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic77 _ _ _ Shared00.fact617 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact3 : ¬(T2Space (sp39)) :=
  propLogic75 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp39) :=
  propLogic76 _ _ _ Shared03.fact344 Shared00.fact615 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic77 _ _ _ Shared00.fact627 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic77 _ _ _ Shared00.fact619 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic75 _ _ _ Shared03.fact319 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact352 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact12 : CompactSpace (sp39) :=
  propLogic76 _ _ _ Shared03.fact336 Shared00.fact609 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic77 _ _ _ Shared00.fact607 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact357 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact18 : ¬(Finite (sp39)) :=
  propLogic75 _ _ _ Shared03.fact347 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact19 : ¬(Countable (sp39)) :=
  propLogic77 _ _ _ Shared00.fact614 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp39)) :=
  propLogic75 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp39)) :=
  propLogic75 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact22 : ¬(BaireSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact23 : T0Space (sp39) :=
  propLogic76 _ _ _ Shared03.fact354 Shared00.fact623 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp44) :=
  propLogic76 _ _ _ Shared03.fact351 Shared01.fact512 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp44) :=
  propLogic76 _ _ _ Shared03.fact343 Shared01.fact515 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic77 _ _ _ Shared01.fact502 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp44)) :=
  propLogic75 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp44) :=
  propLogic76 _ _ _ Shared03.fact344 Shared01.fact498 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic77 _ _ _ Shared01.fact517 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic77 _ _ _ Shared01.fact510 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic75 _ _ _ Shared03.fact319 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact352 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : CompactSpace (sp44) :=
  propLogic76 _ _ _ Shared03.fact336 Shared01.fact488 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic77 _ _ _ Shared01.fact486 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact357 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp44)) :=
  propLogic75 _ _ _ Shared03.fact347 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp44)) :=
  propLogic77 _ _ _ Shared01.fact495 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp44)) :=
  propLogic75 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp44)) :=
  propLogic75 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp44)) :=
  propLogic75 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp44) :=
  propLogic76 _ _ _ Shared03.fact354 Shared01.fact514 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp57) :=
  propLogic36 _ _ _ Shared03.fact351 Shared03.fact568 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact49 : TopologyByExample.TDSpace (sp34) :=
  propLogic31 _ _ fact48 («conditional_rule.open-extension-t-d» (X := (sp57)))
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
private theorem condition52 : Nonempty (sp57) := by
  have h104 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h104
  have h106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h106
  have h102 : Nonempty (sp57) := inferInstance
  exact h102
private theorem fact53 : ¬(T1Space (sp34)) :=
  have _h107 : Nonempty (sp57) := condition52
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h110 : Nonempty (sp57) := condition52
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact55 : ¬(T2Space (sp34)) :=
  have _h113 : Nonempty (sp57) := condition52
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact56 : TopologyByExample.DSpace (sp34) :=
  propLogic31 _ _ Shared02.fact555 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic31 _ _ Shared02.fact571 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact58 : TopologyByExample.SoberSpace (sp34) :=
  propLogic31 _ _ Shared02.fact566 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic29 _ _ Shared02.fact526 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic29 _ _ Shared02.fact562 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact527 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact540 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact549 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact64 : CompactSpace (sp34) :=
  propLogic67 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact65 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact560 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact66 : ¬(PrespectralSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact546 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact541 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact561 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h142 : Nonempty (sp57) := condition52
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact70 : ¬(Finite (sp34)) :=
  propLogic29 _ _ Shared02.fact556 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact71 : ¬(Countable (sp34)) :=
  propLogic29 _ _ Shared02.fact550 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact72 : ¬(FirstCountableTopology (sp34)) :=
  propLogic29 _ _ Shared02.fact558 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact73 : ¬(SecondCountableTopology (sp34)) :=
  propLogic29 _ _ Shared02.fact564 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact74 : ¬(BaireSpace (sp34)) :=
  propLogic29 _ _ Shared02.fact539 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact75 : T0Space (sp34) :=
  propLogic31 _ _ Shared02.fact569 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact76 : T1Space (sp57) :=
  propLogic36 _ _ _ Shared03.fact343 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : TopologyByExample.TDSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact312 Shared01.fact288 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact78 : TopologyByExample.TDSpace (sp22) :=
  propLogic76 _ _ _ Shared01.fact396 fact77 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact79 : T1Space (sp28) :=
  propLogic60 _ _ _ Shared03.fact302 Shared01.fact225 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact80 : T1Space (sp22) :=
  propLogic76 _ _ _ Shared01.fact399 fact79 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic38 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic77 _ _ _ fact81 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact83 : ¬(T2Space (sp28)) :=
  propLogic33 _ _ _ Shared00.fact250 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact84 : ¬(T2Space (sp22)) :=
  propLogic77 _ _ _ fact83 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact85 : TopologyByExample.DSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact303 Shared01.fact262 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact86 : TopologyByExample.DSpace (sp22) :=
  propLogic76 _ _ _ Shared01.fact387 fact85 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact87 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact316 Shared01.fact258 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact88 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic76 _ _ _ Shared01.fact400 fact87 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact293 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact90 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic77 _ _ _ fact89 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact91 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic75 _ _ _ Shared01.fact361 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact393 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact93 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact368 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact94 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact377 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact95 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact259 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact96 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic77 _ _ _ fact95 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact97 : ¬(CompactSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact381 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact98 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact230 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact99 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic77 _ _ _ fact98 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact100 : ¬(PrespectralSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact382 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact101 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic60 _ _ _ Shared03.fact292 Shared01.fact248 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic76 _ _ _ Shared01.fact380 fact101 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact391 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact104 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact401 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact105 : ¬(Finite (sp22)) :=
  propLogic75 _ _ _ Shared01.fact389 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact106 : ¬(Countable (sp22)) :=
  propLogic75 _ _ _ Shared01.fact385 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact107 : ¬(FirstCountableTopology (sp28)) :=
  propLogic33 _ _ _ Shared01.fact268 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(FirstCountableTopology (sp22)) :=
  propLogic77 _ _ _ fact107 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact109 : ¬(SecondCountableTopology (sp28)) :=
  propLogic33 _ _ _ Shared01.fact291 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(SecondCountableTopology (sp22)) :=
  propLogic77 _ _ _ fact109 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact111 : ¬(BaireSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(BaireSpace (sp22)) :=
  propLogic77 _ _ _ fact111 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact113 : T0Space (sp28) :=
  propLogic60 _ _ _ Shared03.fact314 Shared01.fact296 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : T0Space (sp22) :=
  propLogic76 _ _ _ Shared01.fact398 fact113 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp28)))
private theorem fact115 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact396 Shared03.fact351 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact116 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact399 Shared03.fact343 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact117 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact330 Shared01.fact764 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact118 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact379 fact117 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact119 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact120 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact387 Shared03.fact344 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact121 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact400 Shared03.fact356 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact122 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact395 Shared03.fact341 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact123 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact319 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact124 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact352 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact125 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact126 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact127 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact128 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic49 _ _ _ Shared01.fact381 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact129 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact130 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact131 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact380 Shared03.fact335 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact133 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact357 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact134 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact347 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact135 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic49 _ _ _ Shared01.fact385 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact136 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact137 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact138 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact139 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact398 Shared03.fact354 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact140 : TopologyByExample.TDSpace (sp53) :=
  propLogic60 _ _ _ Shared03.fact351 Shared03.fact631 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact141 : ¬(T1Space (sp53)) :=
  propLogic33 _ _ _ Shared03.fact636 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic33 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact143 : ¬(T2Space (sp53)) :=
  propLogic33 _ _ _ Shared03.fact638 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact144 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic33 _ _ _ Shared03.fact613 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic33 _ _ _ Shared03.fact622 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact146 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic33 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact147 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic38 _ _ _ Shared03.fact319 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic33 _ _ _ Shared03.fact615 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact149 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact151 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact152 : CompactSpace (sp53) :=
  propLogic60 _ _ _ Shared03.fact336 Shared03.fact599 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact153 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact154 : ¬(PrespectralSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact155 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic60 _ _ _ Shared03.fact335 Shared02.fact47 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic33 _ _ _ Shared03.fact646 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact158 : ¬(Finite (sp53)) :=
  propLogic33 _ _ _ Shared03.fact616 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact159 : ¬(Countable (sp53)) :=
  propLogic33 _ _ _ Shared03.fact611 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact160 : ¬(FirstCountableTopology (sp53)) :=
  propLogic38 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact161 : ¬(SecondCountableTopology (sp53)) :=
  propLogic33 _ _ _ Shared03.fact627 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact162 : ¬(BaireSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact163 : T0Space (sp53) :=
  propLogic60 _ _ _ Shared03.fact354 Shared03.fact621 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact164 : TopologyByExample.TDSpace (sp66) :=
  propLogic59 _ _ _ Shared03.fact351 Shared03.fact432 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact165 : T1Space (sp66) :=
  propLogic59 _ _ _ Shared03.fact343 Shared03.fact402 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact166 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact167 : ¬(T2Space (sp66)) :=
  propLogic52 _ _ _ Shared03.fact757 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact168 : TopologyByExample.DSpace (sp66) :=
  propLogic59 _ _ _ Shared03.fact344 Shared03.fact403 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact169 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic52 _ _ _ Shared03.fact404 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact170 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic52 _ _ _ Shared03.fact405 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact171 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic52 _ _ _ Shared03.fact400 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic52 _ _ _ Shared03.fact433 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic52 _ _ _ Shared03.fact407 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic52 _ _ _ Shared03.fact406 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact175 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic49 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact176 : CompactSpace (sp66) :=
  propLogic59 _ _ _ Shared03.fact336 Shared03.fact738 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact177 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic49 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact178 : ¬(PrespectralSpace (sp66)) :=
  propLogic49 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact179 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic59 _ _ _ Shared03.fact335 Shared03.fact413 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic49 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic52 _ _ _ Shared03.fact761 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact182 : ¬(Finite (sp66)) :=
  propLogic52 _ _ _ Shared03.fact426 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact183 : ¬(Countable (sp66)) :=
  propLogic52 _ _ _ Shared03.fact422 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact184 : ¬(FirstCountableTopology (sp66)) :=
  propLogic52 _ _ _ Shared03.fact399 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact185 : ¬(SecondCountableTopology (sp66)) :=
  propLogic52 _ _ _ Shared03.fact425 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact186 : ¬(BaireSpace (sp66)) :=
  propLogic49 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact187 : T0Space (sp66) :=
  propLogic59 _ _ _ Shared03.fact354 Shared03.fact438 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact188 : TopologyByExample.TDSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact351 Shared02.fact452 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact189 : ¬(T1Space (sp38)) :=
  propLogic77 _ _ _ Shared02.fact455 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic77 _ _ _ Shared02.fact446 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact191 : ¬(T2Space (sp38)) :=
  propLogic75 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact192 : TopologyByExample.DSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact344 Shared02.fact439 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact193 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic77 _ _ _ Shared02.fact458 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact194 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic77 _ _ _ Shared02.fact451 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact195 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic75 _ _ _ Shared03.fact319 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact352 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : CompactSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact336 Shared02.fact435 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact201 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact202 : ¬(PrespectralSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact203 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic77 _ _ _ Shared02.fact434 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact357 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : ¬(Finite (sp38)) :=
  propLogic75 _ _ _ Shared03.fact347 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : Countable (sp38) :=
  propLogic76 _ _ _ Shared03.fact320 Shared02.fact438 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : ¬(FirstCountableTopology (sp38)) :=
  propLogic75 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : ¬(SecondCountableTopology (sp38)) :=
  propLogic75 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : ¬(BaireSpace (sp38)) :=
  propLogic75 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : T0Space (sp38) :=
  propLogic76 _ _ _ Shared03.fact354 Shared02.fact453 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact212 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic75 _ _ _ Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact213 : ¬(T1Space (sp29)) :=
  propLogic75 _ _ _ Shared03.fact724 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic75 _ _ _ Shared02.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact215 : ¬(T2Space (sp29)) :=
  propLogic75 _ _ _ Shared02.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact216 : TopologyByExample.DSpace (sp55) :=
  propLogic36 _ _ _ Shared03.fact344 Shared02.fact311 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact217 : TopologyByExample.DSpace (sp29) :=
  propLogic76 _ _ _ Shared03.fact708 fact216 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact218 : TopologyByExample.SoberSpace (sp55) :=
  propLogic36 _ _ _ Shared03.fact341 Shared02.fact312 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact219 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact220 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic76 _ _ _ Shared03.fact905 fact219 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact221 : TopologyByExample.SoberSpace (sp29) :=
  propLogic76 _ _ _ Shared03.fact904 fact218 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact222 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic75 _ _ _ Shared03.fact891 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h453 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h453
private theorem fact224 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h452 : Nonempty (OnePoint ℚ) := condition50
  have _h454 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic39 _ _ _ _ _ Shared03.fact352 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact225 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic77 _ _ _ fact224 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact226 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h459 : Nonempty (OnePoint ℚ) := condition50
  have _h460 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ Shared03.fact323 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact227 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic77 _ _ _ fact226 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact228 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h465 : Nonempty (OnePoint ℚ) := condition50
  have _h466 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ Shared03.fact322 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic77 _ _ _ fact228 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact230 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h471 : Nonempty (OnePoint ℚ) := condition50
  have _h472 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ Shared03.fact342 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact231 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic77 _ _ _ fact230 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact232 : CompactSpace (sp55) :=
  propLogic36 _ _ _ Shared03.fact336 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact233 : CompactSpace (sp29) :=
  propLogic76 _ _ _ Shared03.fact694 fact232 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact234 : ¬(LocallyCompactSpace (sp55)) :=
  have _h481 : Nonempty (OnePoint ℚ) := condition50
  have _h482 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic45 _ _ _ Shared03.fact337 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact235 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic77 _ _ _ fact234 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact236 : ¬(PrespectralSpace (sp55)) :=
  have _h487 : Nonempty (OnePoint ℚ) := condition50
  have _h488 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ Shared03.fact338 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact237 : ¬(PrespectralSpace (sp29)) :=
  propLogic77 _ _ _ fact236 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact238 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h493 : Nonempty (OnePoint ℚ) := condition50
  have _h494 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic35 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact239 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic77 _ _ _ fact238 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact240 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h499 : Nonempty (OnePoint ℚ) := condition50
  have _h500 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared03.fact1044 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic77 _ _ _ fact240 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic75 _ _ _ Shared02.fact867 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact243 : ¬(Finite (sp29)) :=
  propLogic75 _ _ _ Shared02.fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact244 : Countable (sp55) :=
  propLogic36 _ _ _ Shared03.fact320 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact245 : Countable (sp29) :=
  propLogic76 _ _ _ Shared03.fact706 fact244 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact246 : ¬(FirstCountableTopology (sp55)) :=
  have _h513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic40 _ _ Shared03.fact318 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact247 : ¬(FirstCountableTopology (sp29)) :=
  propLogic77 _ _ _ fact246 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact248 : ¬(SecondCountableTopology (sp55)) :=
  have _h518 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic40 _ _ Shared03.fact321 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact249 : ¬(SecondCountableTopology (sp29)) :=
  propLogic77 _ _ _ fact248 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact250 : ¬(BaireSpace (sp55)) :=
  have _h523 : Nonempty (OnePoint ℚ) := condition50
  have _h524 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic34 _ _ _ _ _ _ _ Shared03.fact334 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact251 : ¬(BaireSpace (sp29)) :=
  propLogic77 _ _ _ fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact252 : T0Space (sp55) :=
  propLogic36 _ _ _ Shared03.fact354 Shared03.fact1055 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact253 : T0Space (sp29) :=
  propLogic76 _ _ _ Shared03.fact722 fact252 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact254 : TopologyByExample.TDSpace (sp55) :=
  propLogic36 _ _ _ Shared03.fact351 Shared02.fact342 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact255 : ¬(T1Space (sp55)) :=
  have _h534 : Nonempty (OnePoint ℚ) := condition50
  have _h535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared02.fact454 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h538 : Nonempty (OnePoint ℚ) := condition50
  have _h539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic44 _ _ _ Shared01.fact190 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact257 : ¬(T2Space (sp55)) :=
  have _h542 : Nonempty (OnePoint ℚ) := condition50
  have _h543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared01.fact197 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact258 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h546 : Nonempty (OnePoint ℚ) := condition50
  have _h547 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ Shared03.fact319 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact259 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h550 : Nonempty (OnePoint ℚ) := condition50
  have _h551 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared01.fact200 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact260 : ¬(Finite (sp55)) :=
  have _h554 : Nonempty (OnePoint ℚ) := condition50
  have _h555 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared01.fact188 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic33 _ _ _ Shared01.fact228 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact289 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact232 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact231 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact265 : ¬(CompactSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact239 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact266 : ¬(PrespectralSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact251 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic33 _ _ _ Shared01.fact281 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic33 _ _ _ Shared00.fact252 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact269 : ¬(Finite (sp28)) :=
  propLogic33 _ _ _ Shared01.fact264 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact270 : Countable (sp28) :=
  propLogic60 _ _ _ Shared03.fact301 Shared01.fact235 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact271 : TopologyByExample.TDSpace (sp62) :=
  propLogic59 _ _ _ Shared02.fact761 Shared03.fact312 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp64)))
private theorem fact272 : T1Space (sp62) :=
  propLogic59 _ _ _ Shared03.fact339 Shared03.fact302 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp64)))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic52 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp64)))
private theorem fact274 : ¬(T2Space (sp62)) :=
  propLogic52 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp64)))
private theorem fact275 : TopologyByExample.DSpace (sp62) :=
  propLogic59 _ _ _ Shared02.fact754 Shared03.fact303 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp64)))
private theorem fact276 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact770 Shared03.fact316 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp64)))
private theorem fact277 : TopologyByExample.SoberSpace (sp62) :=
  propLogic59 _ _ _ Shared02.fact759 Shared03.fact311 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp64)))
private theorem fact278 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic0 _ _ Shared03.fact307 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp64)))
private theorem fact279 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic52 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp64)))
private theorem fact280 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic12 _ _ _ Shared03.fact312 fact278 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp64)))
private theorem fact281 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic52 _ _ _ fact280 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp64)))
private theorem fact282 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic7 _ _ _ Shared03.fact301 Shared03.fact310 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp64)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp64)))
private theorem fact284 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic52 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp64)))
private theorem fact285 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic52 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp64)))
private theorem fact286 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact298 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact287 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ fact286 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact288 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact311 fact287 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp64)))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic52 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp64)))
private theorem fact290 : ¬(CompactSpace (sp62)) :=
  propLogic49 _ _ _ Shared03.fact348 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp64)))
private theorem fact291 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic52 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp64)))
private theorem fact292 : ¬(PrespectralSpace (sp64)) :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp64)))
private theorem fact293 : ¬(PrespectralSpace (sp62)) :=
  propLogic52 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp64)))
private theorem fact294 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact750 Shared03.fact292 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp64)))
private theorem fact295 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ Shared03.fact298 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
private theorem fact297 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic40 _ _ fact296 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
private theorem fact298 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic52 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp64)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic52 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp64)))
private theorem fact300 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic22 _ _ _ Shared03.fact294 Shared03.fact297 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
private theorem fact301 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact300 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
private theorem fact302 : ¬(Finite (sp64)) :=
  propLogic65 _ _ fact301 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
private theorem fact303 : ¬(Finite (sp62)) :=
  propLogic52 _ _ _ fact302 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp64)))
private theorem fact304 : Countable (sp62) :=
  propLogic59 _ _ _ Shared03.fact327 Shared03.fact301 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp64)))
private theorem fact305 : ¬(FirstCountableTopology (sp62)) :=
  propLogic52 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp64)))
private theorem fact306 : ¬(SecondCountableTopology (sp62)) :=
  propLogic52 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp64)))
private theorem fact307 : ¬(BaireSpace (sp62)) :=
  propLogic49 _ _ _ Shared03.fact333 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp64)))
private theorem fact308 : T0Space (sp62) :=
  propLogic59 _ _ _ Shared03.fact353 Shared03.fact314 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp64)))
private theorem fact309 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared02.fact761 Shared03.fact351 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact310 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared03.fact339 Shared03.fact343 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact311 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact749 fact117 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact312 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact313 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared02.fact754 Shared03.fact344 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact314 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact770 Shared03.fact356 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact315 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared02.fact759 Shared03.fact341 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact316 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact319 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact352 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact318 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact319 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact320 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact321 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic49 _ _ _ Shared03.fact348 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact322 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact323 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact324 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared01.fact750 Shared03.fact335 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact325 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact326 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact357 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact327 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact347 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact328 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared03.fact327 Shared03.fact320 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact329 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact330 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact331 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic52 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact332 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic59 _ _ _ Shared03.fact353 Shared03.fact354 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact333 : TopologyByExample.TDSpace (sp60) :=
  propLogic60 _ _ _ Shared03.fact351 Shared03.fact633 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact334 : ¬(T1Space (sp60)) :=
  propLogic33 _ _ _ Shared03.fact755 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact335 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic33 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : ¬(T2Space (sp60)) :=
  propLogic33 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact743 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic33 _ _ _ Shared02.fact188 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact339 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact340 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic38 _ _ _ Shared03.fact319 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact341 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact352 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact342 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact343 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact344 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact345 : CompactSpace (sp60) :=
  propLogic60 _ _ _ Shared03.fact336 Shared03.fact600 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact346 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact347 : ¬(PrespectralSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact348 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic60 _ _ _ Shared03.fact335 Shared02.fact175 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact349 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic38 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact350 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic33 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(Finite (sp60)) :=
  propLogic33 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact352 : Countable (sp60) :=
  propLogic60 _ _ _ Shared03.fact320 Shared02.fact180 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact353 : ¬(FirstCountableTopology (sp60)) :=
  propLogic38 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact354 : ¬(SecondCountableTopology (sp60)) :=
  propLogic38 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact355 : ¬(BaireSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact588 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : T0Space (sp60) :=
  propLogic60 _ _ _ Shared03.fact354 Shared03.fact632 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact357 : TopologyByExample.TDSpace (sp65) :=
  propLogic59 _ _ _ Shared03.fact351 Shared03.fact505 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact358 : TopologyByExample.TDSpace (sp52) :=
  propLogic31 _ _ fact357 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition359 : Nonempty (sp65) := by
  have h755 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h755
  have h754 : Nonempty (sp65) := inferInstance
  exact h754
private theorem fact360 : ¬(T1Space (sp52)) :=
  have _h756 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact361 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h759 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact362 : ¬(T2Space (sp52)) :=
  have _h762 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact363 : TopologyByExample.DSpace (sp65) :=
  propLogic59 _ _ _ Shared03.fact344 Shared03.fact451 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact364 : TopologyByExample.DSpace (sp52) :=
  propLogic31 _ _ fact363 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact365 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact452 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact366 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic29 _ _ fact365 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact367 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact453 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact368 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic29 _ _ fact367 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic52 _ _ _ Shared03.fact447 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic29 _ _ fact369 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact506 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact372 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic29 _ _ fact371 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact373 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact455 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact374 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic29 _ _ fact373 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact375 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact454 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact376 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic29 _ _ fact375 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact377 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic49 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact378 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic29 _ _ fact377 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact379 : CompactSpace (sp52) :=
  propLogic67 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact380 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic49 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact381 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic29 _ _ fact380 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact382 : ¬(PrespectralSpace (sp65)) :=
  propLogic49 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact383 : ¬(PrespectralSpace (sp52)) :=
  propLogic29 _ _ fact382 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact384 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic59 _ _ _ Shared03.fact335 Shared03.fact464 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact385 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic31 _ _ fact384 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact386 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic49 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic29 _ _ fact386 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact388 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h815 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact389 : ¬(Finite (sp65)) :=
  propLogic52 _ _ _ Shared03.fact488 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact390 : ¬(Finite (sp52)) :=
  propLogic29 _ _ fact389 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact391 : Countable (sp65) :=
  propLogic59 _ _ _ Shared03.fact320 Shared03.fact684 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact392 : Countable (sp52) :=
  propLogic31 _ _ fact391 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact393 : ¬(FirstCountableTopology (sp65)) :=
  propLogic49 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact394 : ¬(FirstCountableTopology (sp52)) :=
  propLogic29 _ _ fact393 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact395 : ¬(SecondCountableTopology (sp65)) :=
  propLogic49 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact396 : ¬(SecondCountableTopology (sp52)) :=
  propLogic29 _ _ fact395 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact397 : ¬(BaireSpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact687 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact398 : ¬(BaireSpace (sp52)) :=
  propLogic29 _ _ fact397 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact399 : T0Space (sp65) :=
  propLogic59 _ _ _ Shared03.fact354 Shared03.fact517 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact400 : T0Space (sp52) :=
  propLogic31 _ _ fact399 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact401 : T1Space (sp65) :=
  propLogic59 _ _ _ Shared03.fact343 Shared03.fact450 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact402 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact403 : ¬(T2Space (sp65)) :=
  propLogic52 _ _ _ Shared03.fact726 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact404 : CompactSpace (sp65) :=
  propLogic59 _ _ _ Shared03.fact336 Shared03.fact693 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact405 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic52 _ _ _ Shared03.fact730 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact406 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact407 : ¬(T1Space (sp59)) :=
  propLogic49 _ _ _ Shared03.fact724 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact408 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic49 _ _ _ Shared02.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact409 : ¬(T2Space (sp59)) :=
  propLogic49 _ _ _ Shared02.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact410 : TopologyByExample.DSpace (sp59) :=
  propLogic59 _ _ _ Shared03.fact708 Shared03.fact344 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact411 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic59 _ _ _ Shared03.fact905 Shared03.fact356 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact412 : TopologyByExample.SoberSpace (sp59) :=
  propLogic59 _ _ _ Shared03.fact904 Shared03.fact341 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact413 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic49 _ _ _ Shared03.fact891 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact352 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact415 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact323 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact416 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact322 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact417 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact418 : CompactSpace (sp59) :=
  propLogic59 _ _ _ Shared03.fact694 Shared03.fact336 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact419 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact337 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact420 : ¬(PrespectralSpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact338 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact421 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic59 _ _ _ Shared02.fact843 Shared03.fact335 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact422 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic49 _ _ _ Shared02.fact867 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact424 : ¬(Finite (sp59)) :=
  propLogic49 _ _ _ Shared02.fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact425 : Countable (sp59) :=
  propLogic59 _ _ _ Shared03.fact706 Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact426 : ¬(FirstCountableTopology (sp59)) :=
  propLogic52 _ _ _ Shared03.fact318 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact427 : ¬(SecondCountableTopology (sp59)) :=
  propLogic52 _ _ _ Shared03.fact321 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact428 : ¬(BaireSpace (sp59)) :=
  propLogic52 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact429 : T0Space (sp59) :=
  propLogic59 _ _ _ Shared03.fact722 Shared03.fact354 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact430 : TopologyByExample.TDSpace (sp63) :=
  propLogic31 _ _ Shared03.fact351 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact431 : ¬(T1Space (sp63)) :=
  have _h902 : Nonempty (OnePoint ℚ) := condition50
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact432 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h905 : Nonempty (OnePoint ℚ) := condition50
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact433 : ¬(T2Space (sp63)) :=
  have _h908 : Nonempty (OnePoint ℚ) := condition50
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact434 : TopologyByExample.DSpace (sp63) :=
  propLogic31 _ _ Shared03.fact344 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact435 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic31 _ _ Shared03.fact356 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact436 : TopologyByExample.SoberSpace (sp63) :=
  propLogic31 _ _ Shared03.fact341 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic29 _ _ Shared03.fact319 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic29 _ _ Shared03.fact352 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact439 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic29 _ _ Shared03.fact323 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact440 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic29 _ _ Shared03.fact322 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact441 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic29 _ _ Shared03.fact342 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact442 : CompactSpace (sp63) :=
  propLogic67 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact443 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic29 _ _ Shared03.fact337 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact444 : ¬(PrespectralSpace (sp63)) :=
  propLogic29 _ _ Shared03.fact338 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact445 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic31 _ _ Shared03.fact335 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic29 _ _ Shared03.fact350 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h937 : Nonempty (OnePoint ℚ) := condition50
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact448 : ¬(Finite (sp63)) :=
  propLogic29 _ _ Shared03.fact347 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact449 : Countable (sp63) :=
  propLogic31 _ _ Shared03.fact320 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact450 : ¬(FirstCountableTopology (sp63)) :=
  propLogic29 _ _ Shared03.fact318 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact451 : ¬(SecondCountableTopology (sp63)) :=
  propLogic29 _ _ Shared03.fact321 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact452 : ¬(BaireSpace (sp63)) :=
  propLogic29 _ _ Shared03.fact334 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact453 : T0Space (sp63) :=
  propLogic31 _ _ Shared03.fact354 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact454 : TopologyByExample.TDSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact351 Shared03.fact312 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact455 : T1Space (sp58) :=
  propLogic59 _ _ _ Shared03.fact343 Shared03.fact302 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact457 : ¬(T2Space (sp58)) :=
  propLogic52 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact458 : TopologyByExample.DSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact344 Shared03.fact303 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact459 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact356 Shared03.fact316 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact460 : TopologyByExample.SoberSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact341 Shared03.fact311 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact461 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic52 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact462 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic52 _ _ _ fact280 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact463 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic52 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact464 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic52 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact465 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic52 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact466 : CompactSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact336 Shared03.fact293 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact467 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic52 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact468 : ¬(PrespectralSpace (sp58)) :=
  propLogic52 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact469 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact335 Shared03.fact292 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact470 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic52 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact471 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact472 : ¬(Finite (sp58)) :=
  propLogic52 _ _ _ fact302 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact473 : Countable (sp58) :=
  propLogic59 _ _ _ Shared03.fact320 Shared03.fact301 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact474 : ¬(FirstCountableTopology (sp58)) :=
  propLogic52 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact475 : ¬(SecondCountableTopology (sp58)) :=
  propLogic52 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact476 : ¬(BaireSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact334 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact477 : T0Space (sp58) :=
  propLogic59 _ _ _ Shared03.fact354 Shared03.fact314 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp64)))
private theorem fact478 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact479 : ¬(T1Space (sp24)) :=
  propLogic75 _ _ _ Shared03.fact724 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact480 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic75 _ _ _ Shared02.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact481 : ¬(T2Space (sp24)) :=
  propLogic75 _ _ _ Shared02.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact482 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nonempty (CofiniteTopology ℕ) := by
  have h1010 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1010
  have h1009 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1010
    exact (inferInstance))
  exact h1009
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition484 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := by
  have h1012 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
  exact h1012
private theorem fact485 : ¬(TopologyByExample.DSpace (sp51)) :=
  have _h1011 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1013 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic33 _ _ _ fact482 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact486 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic77 _ _ _ fact485 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact487 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h1018 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1019 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic39 _ _ _ _ _ Shared03.fact452 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact488 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic77 _ _ _ fact487 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact489 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h1024 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1025 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic38 _ _ _ Shared03.fact453 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact490 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic77 _ _ _ fact489 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic75 _ _ _ Shared03.fact891 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1032 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1033 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic39 _ _ _ _ _ Shared03.fact506 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact493 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic77 _ _ _ fact492 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact494 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1038 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1039 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic38 _ _ _ Shared03.fact455 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic77 _ _ _ fact494 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1044 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1045 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic38 _ _ _ Shared03.fact454 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact497 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic77 _ _ _ fact496 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact498 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
private theorem fact499 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact500 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact501 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic36 _ _ _ Shared03.fact701 fact500 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact502 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact704 fact501 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact503 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
private theorem fact504 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact505 : CompactSpace (sp51) :=
  propLogic36 _ _ _ Shared03.fact693 fact504 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact506 : CompactSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact694 fact505 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact507 : LocallyCompactSpace (sp51) :=
  propLogic36 _ _ _ Shared03.fact700 fact499 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact508 : LocallyCompactSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact703 fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact509 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact510 : PrespectralSpace (sp51) :=
  propLogic36 _ _ _ Shared03.fact696 fact509 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact511 : PrespectralSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact698 fact510 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact512 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic36 _ _ _ Shared03.fact463 fact503 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact513 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp51)))
private theorem fact514 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic76 _ _ _ Shared02.fact843 fact513 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact515 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact690 fact512 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact516 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic75 _ _ _ Shared02.fact867 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact517 : ¬(Finite (sp24)) :=
  propLogic75 _ _ _ Shared02.fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact518 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
private theorem fact519 : ¬(Countable (sp51)) :=
  have _h1086 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1087 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic33 _ _ _ fact518 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact520 : ¬(Countable (sp24)) :=
  propLogic77 _ _ _ fact519 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact521 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact522 : FirstCountableTopology (sp51) :=
  propLogic36 _ _ _ Shared03.fact494 fact521 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact523 : FirstCountableTopology (sp24) :=
  propLogic76 _ _ _ Shared03.fact712 fact522 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact524 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
private theorem fact525 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic111 _ _ _ _ fact524 fact503 fact518 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact526 : ¬(SecondCountableTopology (sp51)) :=
  have _h1100 : Nonempty (CofiniteTopology ℕ) := condition483
  propLogic40 _ _ fact525 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact527 : ¬(SecondCountableTopology (sp24)) :=
  propLogic77 _ _ _ fact526 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact528 : ¬(BaireSpace (sp51)) :=
  have _h1105 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1106 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic34 _ _ _ _ _ _ _ Shared03.fact687 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact529 : ¬(BaireSpace (sp24)) :=
  propLogic77 _ _ _ fact528 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact530 : T0Space (sp51) :=
  propLogic36 _ _ _ Shared03.fact517 fact524 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact531 : T0Space (sp24) :=
  propLogic76 _ _ _ Shared03.fact722 fact530 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact532 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic8 _ _ _ fact524 fact498 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact533 : TopologyByExample.TDSpace (sp51) :=
  propLogic36 _ _ _ Shared03.fact505 fact532 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact534 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
private theorem fact535 : ¬(T1Space (sp51)) :=
  have _h1118 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1119 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic33 _ _ _ fact534 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact536 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1122 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1123 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic45 _ _ _ Shared03.fact714 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact537 : ¬(T2Space (sp51)) :=
  have _h1126 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1127 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic38 _ _ _ Shared03.fact726 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact538 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1130 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1131 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic38 _ _ _ Shared03.fact447 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact539 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1134 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1135 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic38 _ _ _ Shared03.fact730 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact540 : ¬(Finite (sp51)) :=
  have _h1138 : Nonempty (CofiniteTopology ℕ) := condition483
  have _h1139 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  propLogic38 _ _ _ Shared03.fact488 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact541 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic49 _ _ _ Shared03.fact649 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic52 _ _ _ fact541 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact543 : ¬(T1Space (sp12)) :=
  propLogic49 _ _ _ Shared03.fact755 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact544 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact545 : ¬(T2Space (sp12)) :=
  propLogic49 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact546 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic49 _ _ _ Shared03.fact743 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact188 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact189 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact549 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic49 _ _ _ Shared03.fact650 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact550 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic52 _ _ _ fact549 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact551 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
private theorem fact552 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact973 fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact553 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic59 _ _ _ Shared02.fact185 fact552 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact554 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic49 _ _ _ Shared03.fact654 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact555 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic52 _ _ _ fact554 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact556 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic49 _ _ _ Shared03.fact653 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact557 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic52 _ _ _ fact556 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact558 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact669 fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact559 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic59 _ _ _ Shared03.fact608 fact558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact560 : CompactSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact666 fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact561 : CompactSpace (sp12) :=
  propLogic59 _ _ _ Shared03.fact600 fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact562 : LocallyCompactSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact659 fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact563 : LocallyCompactSpace (sp12) :=
  propLogic59 _ _ _ Shared03.fact607 fact562 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact564 : PrespectralSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact658 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact565 : PrespectralSpace (sp12) :=
  propLogic59 _ _ _ Shared03.fact603 fact564 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact566 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact567 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact1073 fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact568 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic59 _ _ _ Shared02.fact175 fact567 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact569 : TopologicalSpace.NoetherianSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact657 fact503 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact570 : TopologicalSpace.NoetherianSpace (sp12) :=
  propLogic59 _ _ _ Shared03.fact596 fact569 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact571 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact572 : ¬(Finite (sp12)) :=
  propLogic49 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact573 : ¬(Countable (sp32)) :=
  propLogic52 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact574 : ¬(Countable (sp12)) :=
  propLogic52 _ _ _ fact573 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact575 : FirstCountableTopology (sp32) :=
  propLogic59 _ _ _ Shared03.fact673 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact576 : FirstCountableTopology (sp12) :=
  propLogic59 _ _ _ Shared03.fact619 fact575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact577 : ¬(SecondCountableTopology (sp32)) :=
  propLogic52 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact578 : ¬(SecondCountableTopology (sp12)) :=
  propLogic52 _ _ _ fact577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact579 : ¬(BaireSpace (sp12)) :=
  propLogic49 _ _ _ Shared03.fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact580 : T0Space (sp32) :=
  propLogic59 _ _ _ Shared03.fact648 fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact581 : T0Space (sp12) :=
  propLogic59 _ _ _ Shared03.fact632 fact580 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact582 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic49 _ _ _ Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact583 : ¬(T1Space (sp17)) :=
  propLogic49 _ _ _ Shared03.fact724 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic49 _ _ _ Shared02.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact585 : ¬(T2Space (sp17)) :=
  propLogic49 _ _ _ Shared02.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact586 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact743 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact587 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic52 _ _ _ fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic38 _ _ _ Shared02.fact188 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic52 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic38 _ _ _ Shared02.fact189 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact591 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic52 _ _ _ fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact592 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic49 _ _ _ Shared03.fact891 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact593 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic60 _ _ _ Shared02.fact185 fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact594 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic59 _ _ _ Shared01.fact173 fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact595 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact596 : TopologyByExample.BSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact586 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact597 : TopologyByExample.BSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact697 fact596 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact598 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact595 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact599 : TopologyByExample.CSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact593 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact600 : TopologyByExample.CSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact702 fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact608 fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact602 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact704 fact601 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact603 : CompactSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact600 fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact604 : CompactSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact694 fact603 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact605 : LocallyCompactSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact607 fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact606 : LocallyCompactSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact703 fact605 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact607 : PrespectralSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact603 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact608 : PrespectralSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact698 fact607 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact609 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic60 _ _ _ Shared02.fact175 fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact610 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic59 _ _ _ Shared02.fact843 fact609 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact611 : TopologicalSpace.NoetherianSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact596 fact503 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact612 : TopologicalSpace.NoetherianSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact690 fact611 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic49 _ _ _ Shared02.fact867 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact614 : ¬(Finite (sp17)) :=
  propLogic49 _ _ _ Shared02.fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact615 : ¬(Countable (sp42)) :=
  propLogic33 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact616 : ¬(Countable (sp17)) :=
  propLogic52 _ _ _ fact615 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact617 : FirstCountableTopology (sp42) :=
  propLogic60 _ _ _ Shared03.fact619 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact618 : FirstCountableTopology (sp17) :=
  propLogic59 _ _ _ Shared03.fact712 fact617 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact619 : ¬(SecondCountableTopology (sp42)) :=
  propLogic33 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact620 : ¬(SecondCountableTopology (sp17)) :=
  propLogic52 _ _ _ fact619 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact621 : ¬(BaireSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact622 : ¬(BaireSpace (sp17)) :=
  propLogic52 _ _ _ fact621 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact623 : T0Space (sp42) :=
  propLogic60 _ _ _ Shared03.fact632 fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact624 : T0Space (sp17) :=
  propLogic59 _ _ _ Shared03.fact722 fact623 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact625 : TopologyByExample.TDSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact633 fact532 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact626 : ¬(T1Space (sp42)) :=
  propLogic38 _ _ _ Shared03.fact755 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact627 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic38 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact628 : ¬(T2Space (sp42)) :=
  propLogic38 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact629 : AlexandrovDiscrete (sp42) :=
  propLogic60 _ _ _ Shared03.fact583 fact498 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic38 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact631 : ¬(Finite (sp42)) :=
  propLogic38 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact632 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact633 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic77 _ _ _ fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact634 : ¬(T1Space (sp4)) :=
  propLogic75 _ _ _ Shared03.fact851 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic75 _ _ _ Shared03.fact837 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact636 : ¬(T2Space (sp4)) :=
  propLogic75 _ _ _ Shared03.fact853 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact637 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic49 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact638 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic77 _ _ _ fact637 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact639 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact640 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic77 _ _ _ fact639 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact641 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact63 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic77 _ _ _ fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact643 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic52 _ _ _ Shared03.fact32 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact644 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic77 _ _ _ fact643 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact645 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic59 _ _ _ fact551 Shared03.fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact646 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic76 _ _ _ Shared02.fact250 fact645 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact647 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact37 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact648 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic77 _ _ _ fact647 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact649 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact39 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact650 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic77 _ _ _ fact649 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact651 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact652 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic77 _ _ _ fact651 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact653 : ¬(CompactSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact654 : ¬(CompactSpace (sp4)) :=
  propLogic77 _ _ _ fact653 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact655 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact656 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic77 _ _ _ fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact657 : ¬(PrespectralSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact47 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact658 : ¬(PrespectralSpace (sp4)) :=
  propLogic77 _ _ _ fact657 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact659 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic75 _ _ _ Shared03.fact781 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic75 _ _ _ Shared03.fact801 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic75 _ _ _ Shared03.fact858 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact662 : ¬(Finite (sp4)) :=
  propLogic75 _ _ _ Shared03.fact833 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact663 : ¬(Countable (sp19)) :=
  propLogic49 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact664 : ¬(Countable (sp4)) :=
  propLogic77 _ _ _ fact663 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact665 : ¬(FirstCountableTopology (sp19)) :=
  propLogic52 _ _ _ Shared03.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact666 : ¬(FirstCountableTopology (sp4)) :=
  propLogic77 _ _ _ fact665 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact667 : ¬(SecondCountableTopology (sp19)) :=
  propLogic52 _ _ _ Shared03.fact60 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact668 : ¬(SecondCountableTopology (sp4)) :=
  propLogic77 _ _ _ fact667 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact669 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
private theorem fact670 : BaireSpace (sp19) :=
  propLogic59 _ _ _ fact669 Shared03.fact38 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact671 : BaireSpace (sp4) :=
  propLogic76 _ _ _ Shared03.fact769 fact670 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact672 : T0Space (sp19) :=
  propLogic59 _ _ _ fact524 Shared03.fact67 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact673 : T0Space (sp4) :=
  propLogic76 _ _ _ Shared03.fact810 fact672 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp19)))
private theorem fact674 : TopologyByExample.TDSpace (sp9) :=
  propLogic59 _ _ _ Shared03.fact312 Shared00.fact506 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact675 : ¬(T1Space (sp9)) :=
  propLogic52 _ _ _ Shared00.fact509 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact676 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic49 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact677 : ¬(T2Space (sp9)) :=
  propLogic49 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact678 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic52 _ _ _ Shared00.fact489 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact679 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic52 _ _ _ Shared00.fact512 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact680 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic52 _ _ _ Shared00.fact504 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact681 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic49 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic49 _ _ _ fact280 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic49 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic49 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact685 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic49 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact686 : CompactSpace (sp9) :=
  propLogic59 _ _ _ Shared03.fact293 Shared00.fact479 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact687 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic49 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact688 : ¬(PrespectralSpace (sp9)) :=
  propLogic49 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact689 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic52 _ _ _ Shared00.fact477 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact690 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic49 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic49 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact692 : ¬(Finite (sp9)) :=
  propLogic49 _ _ _ fact302 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact693 : ¬(Countable (sp9)) :=
  propLogic52 _ _ _ Shared00.fact487 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact694 : ¬(FirstCountableTopology (sp9)) :=
  propLogic49 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact695 : ¬(SecondCountableTopology (sp9)) :=
  propLogic49 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact696 : BaireSpace (sp9) :=
  propLogic59 _ _ _ Shared03.fact290 Shared00.fact475 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact697 : T0Space (sp9) :=
  propLogic59 _ _ _ Shared03.fact314 Shared00.fact507 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact698 : TopologyByExample.TDSpace (sp35) :=
  propLogic36 _ _ _ Shared03.fact312 Shared02.fact342 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact699 : TopologyByExample.TDSpace (sp23) :=
  propLogic59 _ _ _ Shared03.fact432 fact698 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition700 : Nonempty (sp64) := by
  have h1457 : Nonempty (sp64) := inferInstance
  exact h1457
private theorem fact701 : ¬(T1Space (sp35)) :=
  have _h1458 : Nonempty (sp64) := condition700
  have _h1459 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared02.fact454 («conditional_rule.product-t1» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact702 : ¬(T1Space (sp23)) :=
  propLogic52 _ _ _ fact701 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact747 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact704 : ¬(T2Space (sp23)) :=
  propLogic49 _ _ _ Shared03.fact757 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact705 : TopologyByExample.DSpace (sp35) :=
  propLogic36 _ _ _ Shared03.fact303 Shared02.fact311 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact706 : TopologyByExample.DSpace (sp23) :=
  propLogic59 _ _ _ Shared03.fact403 fact705 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact707 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact404 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact708 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact405 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact709 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic49 _ _ _ Shared03.fact400 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact710 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact433 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact711 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact407 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact712 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact406 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact713 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  have _h1484 : Nonempty (sp64) := condition700
  have _h1485 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ fact288 («conditional_rule.product-core-compact» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact714 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic52 _ _ _ fact713 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact715 : CompactSpace (sp35) :=
  propLogic36 _ _ _ Shared03.fact293 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact716 : CompactSpace (sp23) :=
  propLogic59 _ _ _ Shared03.fact738 fact715 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact717 : ¬(LocallyCompactSpace (sp35)) :=
  have _h1494 : Nonempty (sp64) := condition700
  have _h1495 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic45 _ _ _ fact287 («conditional_rule.product-locally-compact-factors» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact718 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic52 _ _ _ fact717 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact719 : ¬(PrespectralSpace (sp35)) :=
  have _h1500 : Nonempty (sp64) := condition700
  have _h1501 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ fact292 («conditional_rule.product-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact720 : ¬(PrespectralSpace (sp23)) :=
  propLogic52 _ _ _ fact719 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact721 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h1506 : Nonempty (sp64) := condition700
  have _h1507 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic35 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact722 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic52 _ _ _ fact721 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact723 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h1512 : Nonempty (sp64) := condition700
  have _h1513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared03.fact1044 («conditional_rule.product-noetherian» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact724 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic52 _ _ _ fact723 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact725 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact761 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact726 : ¬(Finite (sp23)) :=
  propLogic49 _ _ _ Shared03.fact426 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact727 : ¬(Countable (sp23)) :=
  propLogic49 _ _ _ Shared03.fact422 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact728 : ¬(FirstCountableTopology (sp23)) :=
  propLogic49 _ _ _ Shared03.fact399 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact729 : ¬(SecondCountableTopology (sp23)) :=
  propLogic49 _ _ _ Shared03.fact425 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact730 : BaireSpace (sp35) :=
  have _h1528 : Nonempty (sp64) := condition700
  have _h1529 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic41 _ _ _ _ _ _ _ Shared03.fact290 Shared03.fact1028 Shared02.fact313 («conditional_rule.product-baire-transfers» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact731 : BaireSpace (sp23) :=
  propLogic59 _ _ _ Shared03.fact409 fact730 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact732 : T0Space (sp35) :=
  propLogic36 _ _ _ Shared03.fact314 Shared03.fact1055 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact733 : T0Space (sp23) :=
  propLogic59 _ _ _ Shared03.fact438 fact732 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp35)))
private theorem fact734 : TopologyByExample.TDSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact312 Shared03.fact568 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact735 : TopologyByExample.TDSpace (sp26) :=
  propLogic59 _ _ _ Shared03.fact432 fact734 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact736 : T1Space (sp41) :=
  propLogic36 _ _ _ Shared03.fact302 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact737 : T1Space (sp26) :=
  propLogic59 _ _ _ Shared03.fact402 fact736 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact738 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact747 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact739 : ¬(T2Space (sp26)) :=
  propLogic49 _ _ _ Shared03.fact757 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact740 : TopologyByExample.DSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact303 Shared03.fact561 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact741 : TopologyByExample.DSpace (sp26) :=
  propLogic59 _ _ _ Shared03.fact403 fact740 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact742 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact404 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact743 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact405 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact744 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic49 _ _ _ Shared03.fact400 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact745 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact433 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact746 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact407 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact747 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact406 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact748 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  have _h1566 : Nonempty (sp64) := condition700
  have _h1567 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic38 _ _ _ fact288 («conditional_rule.product-core-compact» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact749 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic52 _ _ _ fact748 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact750 : CompactSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact293 Shared02.fact273 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact751 : CompactSpace (sp26) :=
  propLogic59 _ _ _ Shared03.fact738 fact750 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact752 : ¬(LocallyCompactSpace (sp41)) :=
  have _h1576 : Nonempty (sp64) := condition700
  have _h1577 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic45 _ _ _ fact287 («conditional_rule.product-locally-compact-factors» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact753 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic52 _ _ _ fact752 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact754 : ¬(PrespectralSpace (sp41)) :=
  have _h1582 : Nonempty (sp64) := condition700
  have _h1583 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic38 _ _ _ fact292 («conditional_rule.product-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact755 : ¬(PrespectralSpace (sp26)) :=
  propLogic52 _ _ _ fact754 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact756 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h1588 : Nonempty (sp64) := condition700
  have _h1589 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic35 _ _ _ _ _ Shared03.fact553 («conditional_rule.product-coherent-transfers» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact757 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic52 _ _ _ fact756 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact758 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h1594 : Nonempty (sp64) := condition700
  have _h1595 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact291 («conditional_rule.product-noetherian» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic52 _ _ _ fact758 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact760 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact761 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact761 : ¬(Finite (sp26)) :=
  propLogic49 _ _ _ Shared03.fact426 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact762 : ¬(Countable (sp26)) :=
  propLogic49 _ _ _ Shared03.fact422 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact763 : ¬(FirstCountableTopology (sp26)) :=
  propLogic49 _ _ _ Shared03.fact399 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact764 : ¬(SecondCountableTopology (sp26)) :=
  propLogic49 _ _ _ Shared03.fact425 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact765 : BaireSpace (sp41) :=
  have _h1610 : Nonempty (sp64) := condition700
  have _h1611 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic41 _ _ _ _ _ _ _ Shared03.fact290 Shared03.fact557 Shared01.fact54 («conditional_rule.product-baire-transfers» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact766 : BaireSpace (sp26) :=
  propLogic59 _ _ _ Shared03.fact409 fact765 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact767 : T0Space (sp41) :=
  propLogic36 _ _ _ Shared03.fact314 Shared03.fact570 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact768 : T0Space (sp26) :=
  propLogic59 _ _ _ Shared03.fact438 fact767 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp41)))
private theorem fact769 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic75 _ _ _ Shared02.fact513 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact770 : ¬(T1Space (sp21)) :=
  propLogic75 _ _ _ Shared02.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1624 : Nonempty (sp64) := condition700
  have _h1625 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic44 _ _ _ Shared02.fact288 («conditional_rule.product-kc-space-factors» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic77 _ _ _ fact771 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact773 : ¬(T2Space (sp41)) :=
  have _h1630 : Nonempty (sp64) := condition700
  have _h1631 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact302 («conditional_rule.product-t2» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact774 : ¬(T2Space (sp21)) :=
  propLogic77 _ _ _ fact773 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact775 : TopologyByExample.DSpace (sp21) :=
  propLogic76 _ _ _ Shared02.fact499 fact740 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact776 : TopologyByExample.SoberSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact311 Shared02.fact565 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact777 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic2 _ _ fact776 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact778 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic76 _ _ _ Shared02.fact479 fact777 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact779 : TopologyByExample.SoberSpace (sp21) :=
  propLogic76 _ _ _ Shared02.fact478 fact776 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h1646 : Nonempty (sp64) := condition700
  have _h1647 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact262 («conditional_rule.product-alexandrov» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact781 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic77 _ _ _ fact780 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact782 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h1652 : Nonempty (sp64) := condition700
  have _h1653 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic37 _ _ _ _ _ Shared02.fact293 («conditional_rule.product-scott-transfers» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact783 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic77 _ _ _ fact782 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact784 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h1658 : Nonempty (sp64) := condition700
  have _h1659 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact267 («conditional_rule.product-b-space» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic77 _ _ _ fact784 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h1664 : Nonempty (sp64) := condition700
  have _h1665 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact266 («conditional_rule.product-c-space» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic77 _ _ _ fact786 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact788 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic77 _ _ _ fact748 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact789 : CompactSpace (sp21) :=
  propLogic76 _ _ _ Shared02.fact486 fact750 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact790 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic77 _ _ _ fact752 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact791 : ¬(PrespectralSpace (sp21)) :=
  propLogic77 _ _ _ fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact792 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic77 _ _ _ fact756 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic77 _ _ _ fact758 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact794 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1682 : Nonempty (sp64) := condition700
  have _h1683 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact260 («conditional_rule.product-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact795 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic77 _ _ _ fact794 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact796 : ¬(Finite (sp41)) :=
  have _h1688 : Nonempty (sp64) := condition700
  have _h1689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact283 («conditional_rule.product-finite» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact797 : ¬(Finite (sp21)) :=
  propLogic77 _ _ _ fact796 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact798 : ¬(Countable (sp41)) :=
  have _h1694 : Nonempty (sp64) := condition700
  have _h1695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic33 _ _ _ Shared02.fact280 («conditional_rule.product-countable» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact799 : ¬(Countable (sp21)) :=
  propLogic77 _ _ _ fact798 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact800 : ¬(FirstCountableTopology (sp41)) :=
  have _h1700 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic40 _ _ Shared03.fact307 («conditional_rule.product-first-countable-first-factor» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact801 : ¬(FirstCountableTopology (sp21)) :=
  propLogic77 _ _ _ fact800 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact802 : ¬(SecondCountableTopology (sp41)) :=
  have _h1705 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition51
  propLogic40 _ _ Shared03.fact310 («conditional_rule.product-second-countable-first-factor» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact803 : ¬(SecondCountableTopology (sp21)) :=
  propLogic77 _ _ _ fact802 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact804 : BaireSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact890 fact765 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact805 : T0Space (sp21) :=
  propLogic76 _ _ _ Shared02.fact498 fact767 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp41)))
private theorem fact806 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic29 _ _ fact633 («conditional_rule.open-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition807 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1716 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition808 : Nonempty (sp4) := by
  have h1717 : Nonempty TopologyByExample.PosetTwoZeros := condition807
  let : Nonempty TopologyByExample.PosetTwoZeros := h1717
  have h1715 : Nonempty (sp4) := inferInstance
  exact h1715
private theorem fact809 : ¬(T1Space (sp1)) :=
  have _h1718 : Nonempty (sp4) := condition808
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp4)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1721 : Nonempty (sp4) := condition808
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp4)))
private theorem fact811 : ¬(T2Space (sp1)) :=
  have _h1724 : Nonempty (sp4) := condition808
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp4)))
private theorem fact812 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic29 _ _ fact638 («conditional_rule.open-extension-d-space» (X := (sp4)))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic29 _ _ fact640 («conditional_rule.open-extension-well-filtered» (X := (sp4)))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic29 _ _ fact642 («conditional_rule.open-extension-sober» (X := (sp4)))
private theorem fact815 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic29 _ _ fact644 («conditional_rule.open-extension-alexandrov» (X := (sp4)))
private theorem fact816 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic31 _ _ fact646 («conditional_rule.open-extension-scott» (X := (sp4)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic29 _ _ fact648 («conditional_rule.open-extension-b-space» (X := (sp4)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic29 _ _ fact650 («conditional_rule.open-extension-c-space» (X := (sp4)))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic29 _ _ fact652 («conditional_rule.open-extension-core-compact» (X := (sp4)))
private theorem fact820 : CompactSpace (sp1) :=
  propLogic67 _ («conditional_rule.open-extension-compact» (X := (sp4)))
private theorem fact821 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic29 _ _ fact656 («conditional_rule.open-extension-locally-compact» (X := (sp4)))
private theorem fact822 : ¬(PrespectralSpace (sp1)) :=
  propLogic29 _ _ fact658 («conditional_rule.open-extension-compact-open-basis» (X := (sp4)))
private theorem fact823 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic29 _ _ fact659 («conditional_rule.open-extension-coherent» (X := (sp4)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic29 _ _ fact660 («conditional_rule.open-extension-noetherian» (X := (sp4)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1753 : Nonempty (sp4) := condition808
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact826 : ¬(Finite (sp1)) :=
  propLogic29 _ _ fact662 («conditional_rule.open-extension-finite» (X := (sp4)))
private theorem fact827 : ¬(Countable (sp1)) :=
  propLogic29 _ _ fact664 («conditional_rule.open-extension-countable» (X := (sp4)))
private theorem fact828 : ¬(FirstCountableTopology (sp1)) :=
  propLogic29 _ _ fact666 («conditional_rule.open-extension-first-countable» (X := (sp4)))
private theorem fact829 : ¬(SecondCountableTopology (sp1)) :=
  propLogic29 _ _ fact668 («conditional_rule.open-extension-second-countable» (X := (sp4)))
private theorem fact830 : BaireSpace (sp1) :=
  propLogic31 _ _ fact671 («conditional_rule.open-extension-baire» (X := (sp4)))
private theorem fact831 : T0Space (sp1) :=
  propLogic31 _ _ fact673 («conditional_rule.open-extension-t0» (X := (sp4)))
private theorem fact832 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic49 _ _ _ Shared03.fact953 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact833 : ¬(T1Space (sp0)) :=
  propLogic49 _ _ _ Shared03.fact955 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic49 _ _ _ Shared03.fact947 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact835 : ¬(T2Space (sp0)) :=
  propLogic49 _ _ _ Shared03.fact957 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact836 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic52 _ _ _ Shared03.fact988 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact837 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic52 _ _ _ Shared03.fact1001 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact838 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic52 _ _ _ Shared03.fact996 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact839 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic49 _ _ _ Shared03.fact932 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact840 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic59 _ _ _ Shared03.fact951 Shared03.fact994 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact841 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic49 _ _ _ Shared03.fact933 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact842 : TopologyByExample.CSpace (sp0) :=
  propLogic59 _ _ _ Shared03.fact936 Shared03.fact983 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact843 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic59 _ _ _ Shared03.fact941 Shared03.fact986 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact844 : ¬(CompactSpace (sp0)) :=
  propLogic49 _ _ _ Shared03.fact939 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact845 : LocallyCompactSpace (sp0) :=
  propLogic59 _ _ _ Shared03.fact948 Shared03.fact992 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact846 : ¬(PrespectralSpace (sp0)) :=
  propLogic49 _ _ _ Shared03.fact940 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact847 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic52 _ _ _ Shared03.fact984 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact848 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic49 _ _ _ Shared03.fact949 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact849 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic49 _ _ _ Shared03.fact959 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact850 : ¬(Finite (sp0)) :=
  propLogic49 _ _ _ Shared03.fact943 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact851 : ¬(Countable (sp0)) :=
  propLogic49 _ _ _ Shared03.fact942 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact852 : ¬(FirstCountableTopology (sp0)) :=
  propLogic52 _ _ _ Shared03.fact990 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact853 : ¬(SecondCountableTopology (sp0)) :=
  propLogic49 _ _ _ Shared03.fact952 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact854 : BaireSpace (sp0) :=
  propLogic59 _ _ _ Shared03.fact935 Shared03.fact982 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact855 : T0Space (sp0) :=
  propLogic59 _ _ _ Shared03.fact954 Shared03.fact998 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact856 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact809 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact857 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic77 _ _ _ fact856 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact858 : ¬(T1Space (sp16)) :=
  propLogic77 _ _ _ Shared03.fact814 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact859 : ¬(T1Space (sp7)) :=
  propLogic77 _ _ _ fact858 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact860 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact799 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact861 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic77 _ _ _ fact860 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact862 : ¬(T2Space (sp16)) :=
  propLogic77 _ _ _ Shared03.fact816 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact863 : ¬(T2Space (sp7)) :=
  propLogic77 _ _ _ fact862 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact864 : TopologyByExample.DSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact871 Shared03.fact794 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact865 : TopologyByExample.DSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact122 fact864 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact866 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact873 Shared03.fact817 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact867 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact131 fact866 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact868 : TopologyByExample.SoberSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact872 Shared03.fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact869 : TopologyByExample.SoberSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact128 fact868 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact870 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic77 _ _ _ Shared03.fact767 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact871 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic77 _ _ _ fact870 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact872 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact950 Shared03.fact803 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact873 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact126 fact872 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact874 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic75 _ _ _ Shared03.fact867 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact875 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic77 _ _ _ fact874 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact876 : TopologyByExample.CSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact869 Shared03.fact780 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact877 : TopologyByExample.CSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact108 fact876 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact878 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact880 Shared03.fact790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact879 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact119 fact878 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact880 : ¬(CompactSpace (sp7)) :=
  propLogic75 _ _ _ Shared03.fact114 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact881 : LocallyCompactSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact870 Shared03.fact800 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact882 : LocallyCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact118 fact881 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact883 : ¬(PrespectralSpace (sp16)) :=
  propLogic75 _ _ _ Shared03.fact866 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact884 : ¬(PrespectralSpace (sp7)) :=
  propLogic77 _ _ _ fact883 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact885 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact782 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact886 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic77 _ _ _ fact885 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact887 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic75 _ _ _ Shared03.fact124 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact888 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact820 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact889 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic77 _ _ _ fact888 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact890 : ¬(Finite (sp7)) :=
  propLogic75 _ _ _ Shared03.fact113 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact891 : ¬(Countable (sp7)) :=
  propLogic75 _ _ _ Shared03.fact120 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact892 : ¬(FirstCountableTopology (sp16)) :=
  propLogic77 _ _ _ Shared03.fact797 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact893 : ¬(FirstCountableTopology (sp7)) :=
  propLogic77 _ _ _ fact892 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact894 : ¬(SecondCountableTopology (sp7)) :=
  propLogic75 _ _ _ Shared03.fact127 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact895 : BaireSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact934 Shared03.fact776 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact896 : BaireSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact107 fact895 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact897 : T0Space (sp16) :=
  propLogic76 _ _ _ Shared03.fact860 Shared03.fact812 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact898 : T0Space (sp7) :=
  propLogic76 _ _ _ Shared03.fact129 fact897 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp16)))
private theorem fact899 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact997 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact900 : ¬(T1Space (sp3)) :=
  propLogic77 _ _ _ Shared03.fact999 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact901 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact991 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact902 : ¬(T2Space (sp3)) :=
  propLogic77 _ _ _ Shared03.fact1000 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact903 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact988 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact904 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact1001 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact905 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact996 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact906 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic77 _ _ _ Shared03.fact981 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact907 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact950 Shared03.fact994 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact908 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic75 _ _ _ Shared03.fact867 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact909 : TopologyByExample.CSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact869 Shared03.fact983 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact910 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact880 Shared03.fact986 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact911 : CompactSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact877 Shared03.fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact912 : LocallyCompactSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact870 Shared03.fact992 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact913 : ¬(PrespectralSpace (sp3)) :=
  propLogic75 _ _ _ Shared03.fact866 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact914 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact984 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact915 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact993 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact916 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact1002 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact917 : ¬(Finite (sp3)) :=
  propLogic77 _ _ _ Shared03.fact989 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact918 : ¬(Countable (sp3)) :=
  propLogic77 _ _ _ Shared03.fact987 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact919 : ¬(FirstCountableTopology (sp3)) :=
  propLogic77 _ _ _ Shared03.fact990 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact920 : ¬(SecondCountableTopology (sp3)) :=
  propLogic77 _ _ _ Shared03.fact995 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact921 : BaireSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact934 Shared03.fact982 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact922 : T0Space (sp3) :=
  propLogic76 _ _ _ Shared03.fact860 Shared03.fact998 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact923 : CompactSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact877 Shared03.fact786 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact802 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact925 : ¬(Finite (sp16)) :=
  propLogic77 _ _ _ Shared03.fact796 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact926 : ¬(Countable (sp16)) :=
  propLogic77 _ _ _ Shared03.fact792 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact927 : ¬(SecondCountableTopology (sp16)) :=
  propLogic77 _ _ _ Shared03.fact805 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact928 : TopologyByExample.TDSpace (sp61) :=
  propLogic59 _ _ _ Shared01.fact396 Shared03.fact312 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact929 : T1Space (sp61) :=
  propLogic59 _ _ _ Shared01.fact399 Shared03.fact302 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact930 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic52 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact931 : ¬(T2Space (sp61)) :=
  propLogic52 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact932 : TopologyByExample.DSpace (sp61) :=
  propLogic59 _ _ _ Shared01.fact387 Shared03.fact303 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact933 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic59 _ _ _ Shared01.fact400 Shared03.fact316 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact934 : TopologyByExample.SoberSpace (sp61) :=
  propLogic59 _ _ _ Shared01.fact395 Shared03.fact311 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact935 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic52 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact936 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic52 _ _ _ fact280 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact937 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic52 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact938 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic52 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact939 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic52 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact940 : ¬(CompactSpace (sp61)) :=
  propLogic49 _ _ _ Shared01.fact381 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact941 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic52 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact942 : ¬(PrespectralSpace (sp61)) :=
  propLogic52 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact943 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic59 _ _ _ Shared01.fact380 Shared03.fact292 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact944 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic52 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact945 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic52 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact946 : ¬(Finite (sp61)) :=
  propLogic52 _ _ _ fact302 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact947 : ¬(Countable (sp61)) :=
  propLogic49 _ _ _ Shared01.fact385 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact948 : ¬(FirstCountableTopology (sp61)) :=
  propLogic52 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact949 : ¬(SecondCountableTopology (sp61)) :=
  propLogic52 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact950 : BaireSpace (sp61) :=
  propLogic59 _ _ _ Shared01.fact374 Shared03.fact290 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact951 : T0Space (sp61) :=
  propLogic59 _ _ _ Shared01.fact398 Shared03.fact314 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp64)))
private theorem fact952 : ¬(T1Space (sp19)) :=
  propLogic52 _ _ _ Shared03.fact68 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact953 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact53 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact954 : ¬(T2Space (sp19)) :=
  propLogic52 _ _ _ Shared03.fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact955 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic59 _ _ _ fact566 Shared03.fact41 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact956 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact56 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact957 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic52 _ _ _ Shared03.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact958 : ¬(Finite (sp19)) :=
  propLogic52 _ _ _ Shared03.fact50 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact959 : TopologyByExample.TDSpace (sp30) :=
  propLogic60 _ _ _ Shared03.fact312 Shared03.fact631 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact960 : ¬(T1Space (sp30)) :=
  propLogic33 _ _ _ Shared03.fact636 («conditional_rule.sum-t1» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic33 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact962 : ¬(T2Space (sp30)) :=
  propLogic33 _ _ _ Shared03.fact638 («conditional_rule.sum-t2» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact963 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic33 _ _ _ Shared03.fact613 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact964 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic33 _ _ _ Shared03.fact622 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact965 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic33 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact966 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic38 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic33 _ _ _ Shared03.fact615 («conditional_rule.sum-scott» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact968 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic38 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact969 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic38 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact970 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic38 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact971 : CompactSpace (sp30) :=
  propLogic60 _ _ _ Shared03.fact293 Shared03.fact599 («conditional_rule.sum-compact» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact972 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic38 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact973 : ¬(PrespectralSpace (sp30)) :=
  propLogic38 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact974 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic60 _ _ _ Shared03.fact292 Shared02.fact47 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact975 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic38 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic33 _ _ _ Shared03.fact646 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact977 : ¬(Finite (sp30)) :=
  propLogic33 _ _ _ Shared03.fact616 («conditional_rule.sum-finite» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact978 : ¬(Countable (sp30)) :=
  propLogic33 _ _ _ Shared03.fact611 («conditional_rule.sum-countable» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact979 : ¬(FirstCountableTopology (sp30)) :=
  propLogic38 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact980 : ¬(SecondCountableTopology (sp30)) :=
  propLogic33 _ _ _ Shared03.fact627 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact981 : BaireSpace (sp30) :=
  propLogic60 _ _ _ Shared03.fact290 Shared03.fact656 («conditional_rule.sum-baire» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact982 : T0Space (sp30) :=
  propLogic60 _ _ _ Shared03.fact314 Shared03.fact621 («conditional_rule.sum-t0» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact983 : TopologyByExample.TDSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact432 Shared03.fact312 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact984 : T1Space (sp54) :=
  propLogic60 _ _ _ Shared03.fact402 Shared03.fact302 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact747 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact986 : ¬(T2Space (sp54)) :=
  propLogic38 _ _ _ Shared03.fact757 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact987 : TopologyByExample.DSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact403 Shared03.fact303 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact988 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact404 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact405 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic38 _ _ _ Shared03.fact400 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact991 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact433 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact407 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact406 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact994 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic33 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact995 : CompactSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact738 Shared03.fact293 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact996 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic33 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact997 : ¬(PrespectralSpace (sp54)) :=
  propLogic33 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact998 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact413 Shared03.fact292 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic33 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact761 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1001 : ¬(Finite (sp54)) :=
  propLogic38 _ _ _ Shared03.fact426 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1002 : ¬(Countable (sp54)) :=
  propLogic38 _ _ _ Shared03.fact422 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1003 : ¬(FirstCountableTopology (sp54)) :=
  propLogic38 _ _ _ Shared03.fact399 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1004 : ¬(SecondCountableTopology (sp54)) :=
  propLogic38 _ _ _ Shared03.fact425 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1005 : BaireSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact409 Shared03.fact290 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1006 : T0Space (sp54) :=
  propLogic60 _ _ _ Shared03.fact438 Shared03.fact314 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp64)))
private theorem fact1007 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic49 _ _ _ Shared02.fact513 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1008 : ¬(T1Space (sp49)) :=
  propLogic49 _ _ _ Shared02.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1009 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic52 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1010 : ¬(T2Space (sp49)) :=
  propLogic52 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1011 : TopologyByExample.DSpace (sp49) :=
  propLogic59 _ _ _ Shared02.fact499 Shared03.fact303 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1012 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic59 _ _ _ Shared02.fact479 Shared03.fact316 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1013 : TopologyByExample.SoberSpace (sp49) :=
  propLogic59 _ _ _ Shared02.fact478 Shared03.fact311 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1014 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic52 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1015 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic52 _ _ _ fact280 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1016 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic52 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1017 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic52 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1018 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic52 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1019 : CompactSpace (sp49) :=
  propLogic59 _ _ _ Shared02.fact486 Shared03.fact293 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1020 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic52 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1021 : ¬(PrespectralSpace (sp49)) :=
  propLogic52 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1022 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic59 _ _ _ Shared00.fact891 Shared03.fact292 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic52 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1024 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic52 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1025 : ¬(Finite (sp49)) :=
  propLogic52 _ _ _ fact302 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1026 : ¬(Countable (sp49)) :=
  propLogic49 _ _ _ Shared01.fact658 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1027 : ¬(FirstCountableTopology (sp49)) :=
  propLogic52 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1028 : ¬(SecondCountableTopology (sp49)) :=
  propLogic52 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1029 : BaireSpace (sp49) :=
  propLogic59 _ _ _ Shared00.fact890 Shared03.fact290 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1030 : T0Space (sp49) :=
  propLogic59 _ _ _ Shared02.fact498 Shared03.fact314 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp64)))
private theorem fact1031 : TopologyByExample.TDSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact1069 Shared03.fact312 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1032 : T1Space (sp56) :=
  propLogic60 _ _ _ Shared03.fact1071 Shared03.fact302 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic33 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1034 : ¬(T2Space (sp56)) :=
  propLogic33 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1035 : TopologyByExample.DSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact1067 Shared03.fact303 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1036 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact1072 Shared03.fact316 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1037 : TopologyByExample.SoberSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact1068 Shared03.fact311 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1038 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic33 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1039 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic33 _ _ _ fact280 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1040 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic33 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1041 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic33 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1042 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic33 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1043 : CompactSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact1065 Shared03.fact293 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1044 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic33 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1045 : ¬(PrespectralSpace (sp56)) :=
  propLogic33 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1046 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact1064 Shared03.fact292 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1047 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic33 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1048 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic33 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1049 : ¬(Finite (sp56)) :=
  propLogic33 _ _ _ fact302 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1050 : ¬(Countable (sp56)) :=
  propLogic38 _ _ _ Shared03.fact1066 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1051 : ¬(FirstCountableTopology (sp56)) :=
  propLogic33 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1052 : ¬(SecondCountableTopology (sp56)) :=
  propLogic33 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1053 : BaireSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact1061 Shared03.fact290 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1054 : T0Space (sp56) :=
  propLogic60 _ _ _ Shared03.fact1070 Shared03.fact314 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp64)))
private theorem fact1055 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic29 _ _ fact632 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1056 : Nonempty (sp19) := by
  have h2217 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h2217
  have h2216 : Nonempty (sp19) := inferInstance
  exact h2216
private theorem fact1057 : ¬(T1Space (sp6)) :=
  have _h2218 : Nonempty (sp19) := condition1056
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact1058 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2221 : Nonempty (sp19) := condition1056
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact1059 : ¬(T2Space (sp6)) :=
  have _h2224 : Nonempty (sp19) := condition1056
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact1060 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic29 _ _ fact637 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact1061 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic29 _ _ fact639 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact1062 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic29 _ _ fact641 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact1063 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic29 _ _ fact643 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact1064 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic31 _ _ fact645 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact1065 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic29 _ _ fact647 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact1066 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic29 _ _ fact649 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact1067 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic29 _ _ fact651 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact1068 : CompactSpace (sp6) :=
  propLogic67 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact1069 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic29 _ _ fact655 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact1070 : ¬(PrespectralSpace (sp6)) :=
  propLogic29 _ _ fact657 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact1071 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic31 _ _ fact955 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact1072 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic29 _ _ fact956 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact1073 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2253 : Nonempty (sp19) := condition1056
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1074 : ¬(Finite (sp6)) :=
  propLogic29 _ _ fact958 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact1075 : ¬(Countable (sp6)) :=
  propLogic29 _ _ fact663 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact1076 : ¬(FirstCountableTopology (sp6)) :=
  propLogic29 _ _ fact665 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact1077 : ¬(SecondCountableTopology (sp6)) :=
  propLogic29 _ _ fact667 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact1078 : BaireSpace (sp6) :=
  propLogic31 _ _ fact670 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact1079 : T0Space (sp6) :=
  propLogic31 _ _ fact672 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact1080 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact953 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1081 : ¬(T1Space (sp5)) :=
  propLogic49 _ _ _ Shared03.fact955 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1082 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact947 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1083 : ¬(T2Space (sp5)) :=
  propLogic49 _ _ _ Shared03.fact957 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1084 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact1021 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1085 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact1037 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1086 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact1030 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1087 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic49 _ _ _ Shared03.fact932 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1088 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic59 _ _ _ Shared03.fact951 Shared02.fact1027 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1089 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact933 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1090 : TopologyByExample.CSpace (sp5) :=
  propLogic59 _ _ _ Shared03.fact936 Shared02.fact1010 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1091 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic59 _ _ _ Shared03.fact941 Shared02.fact1018 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1092 : ¬(CompactSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact939 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1093 : LocallyCompactSpace (sp5) :=
  propLogic59 _ _ _ Shared03.fact948 Shared02.fact1025 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1094 : ¬(PrespectralSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact940 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1095 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic59 _ _ _ Shared03.fact938 Shared02.fact1013 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1096 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact949 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1097 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact959 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1098 : ¬(Finite (sp5)) :=
  propLogic49 _ _ _ Shared03.fact943 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1099 : ¬(Countable (sp5)) :=
  propLogic49 _ _ _ Shared03.fact942 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1100 : ¬(FirstCountableTopology (sp5)) :=
  propLogic52 _ _ _ Shared02.fact1023 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1101 : ¬(SecondCountableTopology (sp5)) :=
  propLogic49 _ _ _ Shared03.fact952 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1102 : BaireSpace (sp5) :=
  propLogic59 _ _ _ Shared03.fact935 Shared02.fact1007 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1103 : T0Space (sp5) :=
  propLogic59 _ _ _ Shared03.fact954 Shared02.fact1034 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1104 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1032 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1105 : ¬(T1Space (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1106 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1024 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1107 : ¬(T2Space (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1036 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1108 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1021 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1109 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1037 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1110 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1030 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1111 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic77 _ _ _ Shared02.fact999 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1112 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact950 Shared02.fact1027 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic75 _ _ _ Shared03.fact867 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1114 : TopologyByExample.CSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact869 Shared02.fact1010 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1115 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact880 Shared02.fact1018 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1116 : CompactSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact877 Shared02.fact1016 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1117 : LocallyCompactSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact870 Shared02.fact1025 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1118 : ¬(PrespectralSpace (sp11)) :=
  propLogic75 _ _ _ Shared03.fact866 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1119 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact937 Shared02.fact1013 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic75 _ _ _ Shared02.fact1090 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1038 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1122 : ¬(Finite (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1022 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1123 : ¬(Countable (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1020 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1124 : ¬(FirstCountableTopology (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1023 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1125 : ¬(SecondCountableTopology (sp11)) :=
  propLogic77 _ _ _ Shared02.fact1029 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1126 : BaireSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact934 Shared02.fact1007 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1127 : T0Space (sp11) :=
  propLogic76 _ _ _ Shared03.fact860 Shared02.fact1034 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1128 : TopologyByExample.TDSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact312 Shared02.fact343 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1129 : ¬(T1Space (sp10)) :=
  propLogic52 _ _ _ Shared02.fact346 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1130 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic49 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1131 : ¬(T2Space (sp10)) :=
  propLogic49 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1132 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic52 _ _ _ Shared02.fact329 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1133 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic52 _ _ _ Shared02.fact349 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1134 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic52 _ _ _ Shared02.fact339 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1135 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic49 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1136 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic49 _ _ _ fact280 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1137 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic49 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1138 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic49 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1139 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic49 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1140 : CompactSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact293 Shared02.fact321 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1141 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic49 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1142 : ¬(PrespectralSpace (sp10)) :=
  propLogic49 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1143 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic52 _ _ _ Shared02.fact318 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1144 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic49 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1145 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic49 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1146 : ¬(Finite (sp10)) :=
  propLogic49 _ _ _ fact302 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1147 : Countable (sp10) :=
  propLogic59 _ _ _ Shared03.fact301 Shared02.fact327 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1148 : ¬(FirstCountableTopology (sp10)) :=
  propLogic49 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1149 : ¬(SecondCountableTopology (sp10)) :=
  propLogic49 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1150 : BaireSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact290 Shared02.fact316 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1151 : T0Space (sp10) :=
  propLogic59 _ _ _ Shared03.fact314 Shared02.fact344 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1152 : TopologyByExample.TDSpace (sp20) :=
  propLogic31 _ _ fact188 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1153 : Nonempty (sp38) := by
  have h2415 : Nonempty (OnePoint ℚ) := condition50
  let : Nonempty (OnePoint ℚ) := h2415
  have h2414 : Nonempty (sp38) := inferInstance
  exact h2414
private theorem fact1154 : ¬(T1Space (sp20)) :=
  have _h2416 : Nonempty (sp38) := condition1153
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1155 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2419 : Nonempty (sp38) := condition1153
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1156 : ¬(T2Space (sp20)) :=
  have _h2422 : Nonempty (sp38) := condition1153
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1157 : TopologyByExample.DSpace (sp20) :=
  propLogic31 _ _ fact192 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1158 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic29 _ _ fact193 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1159 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic29 _ _ fact194 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1160 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic78 _ _ fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1161 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic96 _ _ _ fact196 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1162 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic29 _ _ fact197 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1163 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic29 _ _ fact198 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1164 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic29 _ _ fact199 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1165 : CompactSpace (sp20) :=
  propLogic31 _ _ fact200 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1166 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic29 _ _ fact201 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1167 : ¬(PrespectralSpace (sp20)) :=
  propLogic29 _ _ fact202 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1168 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic29 _ _ fact203 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1169 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic29 _ _ fact204 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1170 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2451 : Nonempty (sp38) := condition1153
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1171 : ¬(Finite (sp20)) :=
  propLogic29 _ _ fact206 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1172 : Countable (sp20) :=
  propLogic31 _ _ fact207 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1173 : ¬(FirstCountableTopology (sp20)) :=
  propLogic29 _ _ fact208 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1174 : ¬(SecondCountableTopology (sp20)) :=
  propLogic29 _ _ fact209 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1175 : BaireSpace (sp20) :=
  propLogic67 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1176 : T0Space (sp20) :=
  propLogic31 _ _ fact211 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1177 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic75 _ _ _ Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1178 : ¬(T1Space (sp15)) :=
  propLogic75 _ _ _ Shared03.fact724 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1179 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic75 _ _ _ Shared02.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1180 : ¬(T2Space (sp15)) :=
  propLogic75 _ _ _ Shared02.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1181 : TopologyByExample.DSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact708 fact705 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1182 : TopologyByExample.SoberSpace (sp35) :=
  propLogic36 _ _ _ Shared03.fact311 Shared02.fact312 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1183 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic2 _ _ fact1182 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp35)))
private theorem fact1184 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact905 fact1183 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1185 : TopologyByExample.SoberSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact904 fact1182 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1186 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic75 _ _ _ Shared03.fact891 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1187 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h2487 : Nonempty (sp64) := condition700
  have _h2488 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic39 _ _ _ _ _ fact280 («conditional_rule.product-scott-transfers» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1188 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic77 _ _ _ fact1187 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1189 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h2493 : Nonempty (sp64) := condition700
  have _h2494 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ fact283 («conditional_rule.product-b-space» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic77 _ _ _ fact1189 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h2499 : Nonempty (sp64) := condition700
  have _h2500 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ fact282 («conditional_rule.product-c-space» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic77 _ _ _ fact1191 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1193 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic77 _ _ _ fact713 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1194 : CompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact694 fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1195 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic77 _ _ _ fact717 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1196 : ¬(PrespectralSpace (sp15)) :=
  propLogic77 _ _ _ fact719 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic77 _ _ _ fact721 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic77 _ _ _ fact723 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic75 _ _ _ Shared02.fact867 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1200 : ¬(Finite (sp15)) :=
  propLogic75 _ _ _ Shared02.fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1201 : Countable (sp35) :=
  propLogic36 _ _ _ Shared03.fact301 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1202 : Countable (sp15) :=
  propLogic76 _ _ _ Shared03.fact706 fact1201 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1203 : ¬(FirstCountableTopology (sp35)) :=
  have _h2525 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic40 _ _ Shared03.fact307 («conditional_rule.product-first-countable-first-factor» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1204 : ¬(FirstCountableTopology (sp15)) :=
  propLogic77 _ _ _ fact1203 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1205 : ¬(SecondCountableTopology (sp35)) :=
  have _h2530 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic40 _ _ Shared03.fact310 («conditional_rule.product-second-countable-first-factor» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1206 : ¬(SecondCountableTopology (sp15)) :=
  propLogic77 _ _ _ fact1205 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1207 : BaireSpace (sp15) :=
  propLogic76 _ _ _ Shared02.fact840 fact730 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1208 : T0Space (sp15) :=
  propLogic76 _ _ _ Shared03.fact722 fact732 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp35)))
private theorem fact1209 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2538 : Nonempty (sp64) := condition700
  have _h2539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic44 _ _ _ Shared01.fact190 («conditional_rule.product-kc-space-factors» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1210 : ¬(T2Space (sp35)) :=
  have _h2542 : Nonempty (sp64) := condition700
  have _h2543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared01.fact197 («conditional_rule.product-t2» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1211 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h2546 : Nonempty (sp64) := condition700
  have _h2547 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic38 _ _ _ fact278 («conditional_rule.product-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2550 : Nonempty (sp64) := condition700
  have _h2551 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared01.fact200 («conditional_rule.product-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1213 : ¬(Finite (sp35)) :=
  have _h2554 : Nonempty (sp64) := condition700
  have _h2555 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition223
  propLogic33 _ _ _ Shared01.fact188 («conditional_rule.product-finite» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1214 : TopologyByExample.TDSpace (sp47) :=
  propLogic60 _ _ _ Shared03.fact312 Shared03.fact895 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1215 : T1Space (sp47) :=
  propLogic60 _ _ _ Shared03.fact302 Shared03.fact894 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1216 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic38 _ _ _ Shared03.fact308 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1217 : ¬(T2Space (sp47)) :=
  propLogic38 _ _ _ Shared03.fact315 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1218 : TopologyByExample.DSpace (sp47) :=
  propLogic60 _ _ _ Shared03.fact303 Shared03.fact918 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1219 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic60 _ _ _ Shared03.fact316 Shared02.fact1069 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1220 : TopologyByExample.SoberSpace (sp47) :=
  propLogic60 _ _ _ Shared03.fact311 Shared03.fact926 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1221 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic38 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1222 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic38 _ _ _ fact280 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1223 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic38 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1224 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic38 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1225 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic38 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1226 : CompactSpace (sp47) :=
  propLogic60 _ _ _ Shared03.fact293 Shared02.fact722 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1227 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic38 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1228 : ¬(PrespectralSpace (sp47)) :=
  propLogic38 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1229 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic33 _ _ _ Shared03.fact908 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1230 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic38 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1231 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic38 _ _ _ Shared03.fact317 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1232 : ¬(Finite (sp47)) :=
  propLogic38 _ _ _ fact302 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1233 : Countable (sp47) :=
  propLogic60 _ _ _ Shared03.fact301 Shared03.fact916 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1234 : ¬(FirstCountableTopology (sp47)) :=
  propLogic38 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1235 : ¬(SecondCountableTopology (sp47)) :=
  propLogic38 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1236 : BaireSpace (sp47) :=
  propLogic60 _ _ _ Shared03.fact290 Shared03.fact903 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1237 : T0Space (sp47) :=
  propLogic60 _ _ _ Shared03.fact314 Shared03.fact929 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1238 : TopologyByExample.TDSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact312 Shared03.fact283 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : ¬(T1Space (sp46)) :=
  propLogic33 _ _ _ Shared03.fact284 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic33 _ _ _ Shared03.fact277 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(T2Space (sp46)) :=
  propLogic33 _ _ _ Shared03.fact285 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic33 _ _ _ Shared03.fact274 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic33 _ _ _ Shared03.fact281 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic33 _ _ _ Shared03.fact282 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic38 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic38 _ _ _ fact280 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic38 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic38 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic38 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : CompactSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact293 Shared03.fact269 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic38 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : ¬(PrespectralSpace (sp46)) :=
  propLogic38 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact292 Shared03.fact268 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic38 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic33 _ _ _ Shared03.fact287 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : ¬(Finite (sp46)) :=
  propLogic33 _ _ _ Shared03.fact275 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : Countable (sp46) :=
  propLogic60 _ _ _ Shared03.fact301 Shared03.fact273 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(FirstCountableTopology (sp46)) :=
  propLogic38 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : ¬(SecondCountableTopology (sp46)) :=
  propLogic38 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : BaireSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact290 Shared03.fact265 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : T0Space (sp46) :=
  propLogic60 _ _ _ Shared03.fact314 Shared03.fact280 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : TopologyByExample.TDSpace (sp50) :=
  propLogic31 _ _ fact357 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1263 : ¬(T1Space (sp50)) :=
  have _h2656 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1264 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2659 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1265 : ¬(T2Space (sp50)) :=
  have _h2662 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1266 : TopologyByExample.DSpace (sp50) :=
  propLogic31 _ _ fact363 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1267 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic29 _ _ fact365 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1268 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic29 _ _ fact367 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1269 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic78 _ _ fact369 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1270 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic96 _ _ _ fact371 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1271 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic29 _ _ fact373 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1272 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic29 _ _ fact375 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1273 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic29 _ _ fact377 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1274 : CompactSpace (sp50) :=
  propLogic31 _ _ fact404 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1275 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic29 _ _ fact380 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1276 : ¬(PrespectralSpace (sp50)) :=
  propLogic29 _ _ fact382 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1277 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic31 _ _ fact384 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1278 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic29 _ _ fact386 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1279 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2691 : Nonempty (sp65) := condition359
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1280 : ¬(Finite (sp50)) :=
  propLogic29 _ _ fact389 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1281 : Countable (sp50) :=
  propLogic31 _ _ fact391 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1282 : ¬(FirstCountableTopology (sp50)) :=
  propLogic29 _ _ fact393 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1283 : ¬(SecondCountableTopology (sp50)) :=
  propLogic29 _ _ fact395 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1284 : BaireSpace (sp50) :=
  propLogic67 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1285 : T0Space (sp50) :=
  propLogic31 _ _ fact399 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1286 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic49 _ _ _ Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1287 : ¬(T1Space (sp48)) :=
  propLogic49 _ _ _ Shared03.fact724 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1288 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic49 _ _ _ Shared02.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1289 : ¬(T2Space (sp48)) :=
  propLogic49 _ _ _ Shared02.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1290 : TopologyByExample.DSpace (sp48) :=
  propLogic59 _ _ _ Shared03.fact708 Shared03.fact303 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1291 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic59 _ _ _ Shared03.fact905 Shared03.fact316 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1292 : TopologyByExample.SoberSpace (sp48) :=
  propLogic59 _ _ _ Shared03.fact904 Shared03.fact311 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1293 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic49 _ _ _ Shared03.fact891 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1294 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic52 _ _ _ fact280 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1295 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic52 _ _ _ fact283 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1296 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic52 _ _ _ fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1297 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic52 _ _ _ fact288 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1298 : CompactSpace (sp48) :=
  propLogic59 _ _ _ Shared03.fact694 Shared03.fact293 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1299 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic52 _ _ _ fact287 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1300 : ¬(PrespectralSpace (sp48)) :=
  propLogic52 _ _ _ fact292 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1301 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic59 _ _ _ Shared02.fact843 Shared03.fact292 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1302 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic52 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1303 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic49 _ _ _ Shared02.fact867 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1304 : ¬(Finite (sp48)) :=
  propLogic49 _ _ _ Shared02.fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1305 : Countable (sp48) :=
  propLogic59 _ _ _ Shared03.fact706 Shared03.fact301 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1306 : ¬(FirstCountableTopology (sp48)) :=
  propLogic52 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1307 : ¬(SecondCountableTopology (sp48)) :=
  propLogic52 _ _ _ Shared03.fact310 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1308 : BaireSpace (sp48) :=
  propLogic59 _ _ _ Shared02.fact840 Shared03.fact290 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1309 : T0Space (sp48) :=
  propLogic59 _ _ _ Shared03.fact722 Shared03.fact314 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1310 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic52 _ _ _ Shared03.fact889 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1311 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic77 _ _ _ fact1310 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1312 : ¬(T1Space (sp13)) :=
  propLogic49 _ _ _ fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1313 : ¬(T1Space (sp2)) :=
  propLogic77 _ _ _ fact1312 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1314 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
private theorem fact1315 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic12 _ _ _ fact503 fact1314 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic49 _ _ _ fact1315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1317 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic77 _ _ _ fact1316 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1318 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1319 : ¬(T2Space (sp13)) :=
  propLogic49 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1320 : ¬(T2Space (sp2)) :=
  propLogic77 _ _ _ fact1319 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1321 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic49 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1322 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic77 _ _ _ fact1321 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic26 _ _ _ fact524 fact482 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1324 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic49 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1325 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic77 _ _ _ fact1324 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic0 _ _ fact1323 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1327 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic49 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1328 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic77 _ _ _ fact1327 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic52 _ _ _ Shared03.fact865 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1330 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic77 _ _ _ fact1329 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1331 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic59 _ _ _ fact551 Shared03.fact887 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1332 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic76 _ _ _ Shared03.fact973 fact1331 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1333 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic52 _ _ _ Shared03.fact868 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1334 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic77 _ _ _ fact1333 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1335 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic75 _ _ _ Shared03.fact653 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1336 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic59 _ _ _ fact500 Shared03.fact881 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1337 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic76 _ _ _ Shared03.fact669 fact1336 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1338 : CompactSpace (sp13) :=
  propLogic59 _ _ _ fact504 Shared03.fact878 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1339 : CompactSpace (sp2) :=
  propLogic76 _ _ _ Shared03.fact666 fact1338 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1340 : LocallyCompactSpace (sp13) :=
  propLogic59 _ _ _ fact499 Shared03.fact885 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1341 : LocallyCompactSpace (sp2) :=
  propLogic76 _ _ _ Shared03.fact659 fact1340 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1342 : ¬(PrespectralSpace (sp13)) :=
  propLogic52 _ _ _ Shared03.fact879 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1343 : ¬(PrespectralSpace (sp2)) :=
  propLogic77 _ _ _ fact1342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1344 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic52 _ _ _ Shared03.fact876 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1345 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic77 _ _ _ fact1344 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic52 _ _ _ Shared03.fact886 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1347 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic77 _ _ _ fact1346 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1348 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact1318 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1349 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic5 _ _ _ fact524 fact1348 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic49 _ _ _ fact1349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic77 _ _ _ fact1350 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1352 : ¬(Finite (sp13)) :=
  propLogic49 _ _ _ fact1314 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1353 : ¬(Finite (sp2)) :=
  propLogic77 _ _ _ fact1352 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1354 : ¬(Countable (sp13)) :=
  propLogic49 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1355 : ¬(Countable (sp2)) :=
  propLogic77 _ _ _ fact1354 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1356 : FirstCountableTopology (sp13) :=
  propLogic59 _ _ _ fact521 Shared03.fact884 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1357 : FirstCountableTopology (sp2) :=
  propLogic76 _ _ _ Shared03.fact673 fact1356 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1358 : ¬(SecondCountableTopology (sp13)) :=
  propLogic49 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1359 : ¬(SecondCountableTopology (sp2)) :=
  propLogic77 _ _ _ fact1358 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1360 : BaireSpace (sp13) :=
  propLogic59 _ _ _ fact669 Shared03.fact874 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1361 : BaireSpace (sp2) :=
  propLogic76 _ _ _ Shared03.fact962 fact1360 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1362 : T0Space (sp13) :=
  propLogic59 _ _ _ fact524 Shared03.fact890 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1363 : T0Space (sp2) :=
  propLogic76 _ _ _ Shared03.fact648 fact1362 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp13)))
private theorem fact1364 : TopologyByExample.CSpace (sp13) :=
  propLogic59 _ _ _ fact598 Shared03.fact875 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1365 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic52 _ _ _ fact541 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1366 : ¬(T1Space (sp14)) :=
  propLogic49 _ _ _ Shared03.fact851 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1367 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic49 _ _ _ Shared03.fact837 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1368 : ¬(T2Space (sp14)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1369 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic52 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1370 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic52 _ _ _ fact1369 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1371 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic52 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic52 _ _ _ fact1371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1373 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic52 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1374 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic52 _ _ _ fact1373 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1375 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic52 _ _ _ fact549 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1376 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic59 _ _ _ Shared02.fact250 fact552 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1377 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic52 _ _ _ fact554 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1378 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic52 _ _ _ fact556 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1379 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic59 _ _ _ Shared03.fact788 fact558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1380 : CompactSpace (sp14) :=
  propLogic59 _ _ _ Shared03.fact783 fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1381 : LocallyCompactSpace (sp14) :=
  propLogic59 _ _ _ Shared03.fact787 fact562 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1382 : PrespectralSpace (sp14) :=
  propLogic59 _ _ _ Shared03.fact828 fact564 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1383 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic49 _ _ _ Shared03.fact781 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1384 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic49 _ _ _ Shared03.fact801 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic49 _ _ _ Shared03.fact858 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1386 : ¬(Finite (sp14)) :=
  propLogic49 _ _ _ Shared03.fact833 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1387 : ¬(Countable (sp14)) :=
  propLogic52 _ _ _ fact573 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1388 : FirstCountableTopology (sp14) :=
  propLogic59 _ _ _ Shared03.fact835 fact575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1389 : ¬(SecondCountableTopology (sp14)) :=
  propLogic52 _ _ _ fact577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1390 : BaireSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact962 fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1391 : BaireSpace (sp14) :=
  propLogic59 _ _ _ Shared03.fact769 fact1390 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1392 : T0Space (sp14) :=
  propLogic59 _ _ _ Shared03.fact810 fact580 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact1393 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic52 _ _ _ Shared02.fact945 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1394 : ¬(T1Space (sp18)) :=
  propLogic49 _ _ _ fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic49 _ _ _ fact1315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1396 : ¬(T2Space (sp18)) :=
  propLogic49 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1397 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic49 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic49 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic49 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic52 _ _ _ Shared02.fact915 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic59 _ _ _ fact551 Shared02.fact940 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : TopologyByExample.BSpace (sp18) :=
  propLogic59 _ _ _ fact595 Shared02.fact917 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : TopologyByExample.CSpace (sp18) :=
  propLogic59 _ _ _ fact598 Shared02.fact920 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic59 _ _ _ fact500 Shared02.fact929 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : CompactSpace (sp18) :=
  propLogic59 _ _ _ fact504 Shared02.fact924 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : LocallyCompactSpace (sp18) :=
  propLogic59 _ _ _ fact499 Shared02.fact937 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : PrespectralSpace (sp18) :=
  propLogic59 _ _ _ fact509 Shared02.fact927 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic52 _ _ _ Shared02.fact922 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic52 _ _ _ Shared01.fact605 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic49 _ _ _ fact1349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : ¬(Finite (sp18)) :=
  propLogic49 _ _ _ fact1314 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1412 : ¬(Countable (sp18)) :=
  propLogic49 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : FirstCountableTopology (sp18) :=
  propLogic59 _ _ _ fact521 Shared02.fact934 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : ¬(SecondCountableTopology (sp18)) :=
  propLogic49 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : BaireSpace (sp18) :=
  propLogic59 _ _ _ fact669 Shared01.fact583 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : T0Space (sp18) :=
  propLogic59 _ _ _ fact524 Shared02.fact947 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : TopologyByExample.TDSpace (sp43) :=
  propLogic59 _ _ _ Shared02.fact254 fact532 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1418 : ¬(T1Space (sp43)) :=
  propLogic52 _ _ _ fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic52 _ _ _ fact1315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1420 : ¬(T2Space (sp43)) :=
  propLogic52 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1421 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic52 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1422 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic52 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1423 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic52 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1424 : AlexandrovDiscrete (sp43) :=
  propLogic59 _ _ _ Shared03.fact777 fact498 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1425 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic59 _ _ _ Shared02.fact250 fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1426 : TopologyByExample.BSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact778 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1427 : TopologyByExample.CSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact779 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1428 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact788 fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1429 : CompactSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact783 fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1430 : LocallyCompactSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact787 fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1431 : PrespectralSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact828 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1432 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact781 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact801 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic52 _ _ _ fact1349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1435 : ¬(Finite (sp43)) :=
  propLogic52 _ _ _ fact1314 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1436 : ¬(Countable (sp43)) :=
  propLogic52 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1437 : FirstCountableTopology (sp43) :=
  propLogic59 _ _ _ Shared03.fact835 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1438 : ¬(SecondCountableTopology (sp43)) :=
  propLogic52 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1439 : BaireSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact769 fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1440 : T0Space (sp43) :=
  propLogic59 _ _ _ Shared03.fact810 fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1441 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic77 _ _ _ fact541 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1442 : ¬(T1Space (sp32)) :=
  propLogic52 _ _ _ fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1443 : ¬(T1Space (sp8)) :=
  propLogic77 _ _ _ fact1442 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic52 _ _ _ fact1315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1445 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic77 _ _ _ fact1444 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1446 : ¬(T2Space (sp32)) :=
  propLogic52 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1447 : ¬(T2Space (sp8)) :=
  propLogic77 _ _ _ fact1446 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1448 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic77 _ _ _ fact1369 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1449 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic77 _ _ _ fact1371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1450 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic77 _ _ _ fact1373 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic77 _ _ _ fact549 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1452 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact950 fact552 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1453 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic77 _ _ _ fact554 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1454 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic77 _ _ _ fact556 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1455 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact880 fact558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1456 : CompactSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact877 fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1457 : LocallyCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact870 fact562 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1458 : ¬(PrespectralSpace (sp8)) :=
  propLogic75 _ _ _ Shared03.fact866 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1459 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact937 fact567 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic75 _ _ _ Shared02.fact1090 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1461 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic52 _ _ _ fact1349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic77 _ _ _ fact1461 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1463 : ¬(Finite (sp32)) :=
  propLogic52 _ _ _ fact1314 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1464 : ¬(Finite (sp8)) :=
  propLogic77 _ _ _ fact1463 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1465 : ¬(Countable (sp8)) :=
  propLogic77 _ _ _ fact573 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1466 : FirstCountableTopology (sp8) :=
  propLogic76 _ _ _ Shared03.fact883 fact575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1467 : ¬(SecondCountableTopology (sp8)) :=
  propLogic77 _ _ _ fact577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1468 : BaireSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact934 fact1390 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1469 : T0Space (sp8) :=
  propLogic76 _ _ _ Shared03.fact860 fact580 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp32)))
private theorem fact1470 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact888 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1471 : ¬(T1Space (sp33)) :=
  propLogic52 _ _ _ fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic52 _ _ _ fact1315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1473 : ¬(T2Space (sp33)) :=
  propLogic52 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1474 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic52 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1475 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic52 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1476 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic52 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic49 _ _ _ Shared03.fact863 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1478 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact950 fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1480 : TopologyByExample.CSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact869 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1481 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact880 fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1482 : CompactSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact877 fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : LocallyCompactSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact870 fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1484 : ¬(PrespectralSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact937 fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic49 _ _ _ Shared02.fact1090 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic52 _ _ _ fact1349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1488 : ¬(Finite (sp33)) :=
  propLogic52 _ _ _ fact1314 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1489 : ¬(Countable (sp33)) :=
  propLogic52 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1490 : FirstCountableTopology (sp33) :=
  propLogic59 _ _ _ Shared03.fact883 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1491 : ¬(SecondCountableTopology (sp33)) :=
  propLogic52 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1492 : BaireSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact934 fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1493 : T0Space (sp33) :=
  propLogic59 _ _ _ Shared03.fact860 fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1494 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic49 _ _ _ Shared03.fact542 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1495 : ¬(T1Space (sp37)) :=
  propLogic52 _ _ _ fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1496 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic52 _ _ _ fact1315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1497 : ¬(T2Space (sp37)) :=
  propLogic52 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1498 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic52 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1499 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic52 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1500 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic52 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1501 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic49 _ _ _ Shared03.fact528 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1502 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact547 fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1503 : TopologyByExample.BSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact529 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1504 : TopologyByExample.CSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact530 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1505 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact539 fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1506 : CompactSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact537 fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1507 : LocallyCompactSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact531 fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1508 : PrespectralSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact538 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1509 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact536 fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1510 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic49 _ _ _ Shared03.fact546 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic52 _ _ _ fact1349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1512 : ¬(Finite (sp37)) :=
  propLogic52 _ _ _ fact1314 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1513 : ¬(Countable (sp37)) :=
  propLogic52 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1514 : FirstCountableTopology (sp37) :=
  propLogic59 _ _ _ Shared03.fact541 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1515 : ¬(SecondCountableTopology (sp37)) :=
  propLogic52 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1516 : BaireSpace (sp37) :=
  propLogic59 _ _ _ Shared03.fact535 fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1517 : T0Space (sp37) :=
  propLogic59 _ _ _ Shared03.fact525 fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1518 : TopologyByExample.TDSpace (sp27) :=
  propLogic31 _ _ fact533 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1519 : Nonempty (sp51) := by
  have h3171 : Nonempty (CofiniteTopology ℕ) := condition483
  let : Nonempty (CofiniteTopology ℕ) := h3171
  have h3172 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition484
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h3172
  have h3170 : Nonempty (sp51) := inferInstance
  exact h3170
private theorem fact1520 : ¬(T1Space (sp27)) :=
  have _h3173 : Nonempty (sp51) := condition1519
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3176 : Nonempty (sp51) := condition1519
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1522 : ¬(T2Space (sp27)) :=
  have _h3179 : Nonempty (sp51) := condition1519
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1523 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic29 _ _ fact485 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ fact487 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ fact489 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic78 _ _ fact538 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1527 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic96 _ _ _ fact492 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1528 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ fact494 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1529 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ fact496 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1530 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic31 _ _ fact501 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1531 : CompactSpace (sp27) :=
  propLogic31 _ _ fact505 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1532 : LocallyCompactSpace (sp27) :=
  propLogic31 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1533 : PrespectralSpace (sp27) :=
  propLogic31 _ _ fact510 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1534 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic31 _ _ fact513 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1535 : TopologicalSpace.NoetherianSpace (sp27) :=
  propLogic31 _ _ fact512 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3208 : Nonempty (sp51) := condition1519
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1537 : ¬(Finite (sp27)) :=
  propLogic29 _ _ fact540 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1538 : ¬(Countable (sp27)) :=
  propLogic29 _ _ fact519 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1539 : FirstCountableTopology (sp27) :=
  propLogic31 _ _ fact522 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1540 : ¬(SecondCountableTopology (sp27)) :=
  propLogic29 _ _ fact526 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1541 : BaireSpace (sp27) :=
  propLogic67 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1542 : T0Space (sp27) :=
  propLogic31 _ _ fact530 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1543 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic38 _ _ _ Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1544 : ¬(T1Space (sp40)) :=
  propLogic38 _ _ _ Shared03.fact724 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic38 _ _ _ Shared02.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1546 : ¬(T2Space (sp40)) :=
  propLogic38 _ _ _ Shared02.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1547 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic33 _ _ _ fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1548 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic33 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1549 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic33 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1550 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic38 _ _ _ Shared03.fact891 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1551 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic60 _ _ _ Shared01.fact173 fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1552 : TopologyByExample.BSpace (sp40) :=
  propLogic60 _ _ _ Shared03.fact697 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1553 : TopologyByExample.CSpace (sp40) :=
  propLogic60 _ _ _ Shared03.fact702 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1554 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic60 _ _ _ Shared03.fact704 fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1555 : CompactSpace (sp40) :=
  propLogic60 _ _ _ Shared03.fact694 fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1556 : LocallyCompactSpace (sp40) :=
  propLogic60 _ _ _ Shared03.fact703 fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1557 : PrespectralSpace (sp40) :=
  propLogic60 _ _ _ Shared03.fact698 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1558 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic60 _ _ _ Shared02.fact843 fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1559 : TopologicalSpace.NoetherianSpace (sp40) :=
  propLogic60 _ _ _ Shared03.fact690 fact503 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic38 _ _ _ Shared02.fact867 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1561 : ¬(Finite (sp40)) :=
  propLogic38 _ _ _ Shared02.fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1562 : ¬(Countable (sp40)) :=
  propLogic33 _ _ _ fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1563 : FirstCountableTopology (sp40) :=
  propLogic60 _ _ _ Shared03.fact712 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1564 : ¬(SecondCountableTopology (sp40)) :=
  propLogic33 _ _ _ fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1565 : BaireSpace (sp40) :=
  propLogic60 _ _ _ Shared02.fact840 fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1566 : T0Space (sp40) :=
  propLogic60 _ _ _ Shared03.fact722 fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1567 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic33 _ _ _ Shared02.fact35 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1568 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic38 _ _ _ fact1567 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1569 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic33 _ _ _ Shared01.fact795 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1570 : ¬(T1Space (sp25)) :=
  propLogic38 _ _ _ fact1569 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact564 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1572 : ¬(T2Space (sp25)) :=
  propLogic33 _ _ _ Shared03.fact576 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1573 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic33 _ _ _ Shared02.fact17 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1574 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic38 _ _ _ fact1573 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1575 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1576 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1577 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic33 _ _ _ Shared03.fact359 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1578 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact384 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1579 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact362 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1580 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact361 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1581 : RegularSpace (OnePoint ℕ) :=
  propLogic100 _ _ _ _ Shared03.fact79 Shared03.fact100 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact1582 : CompactSpace (OnePoint ℕ) :=
  propLogic67 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1583 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact1582 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1584 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic36 _ _ _ fact1581 fact1583 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1585 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1584 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint ℕ)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1585 Shared03.fact87 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1587 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1586 Shared02.fact13 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1588 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic60 _ _ _ fact1587 Shared03.fact373 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1589 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic122 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1590 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ fact1589 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1591 : ¬(CompactSpace (sp25)) :=
  propLogic38 _ _ _ fact1590 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1592 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1584 Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1593 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1592 Shared02.fact12 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1594 : LocallyCompactSpace (sp25) :=
  propLogic60 _ _ _ fact1593 Shared03.fact372 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1595 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic33 _ _ _ Shared02.fact0 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1596 : ¬(PrespectralSpace (sp25)) :=
  propLogic38 _ _ _ fact1595 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1597 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic92 _ _ _ _ _ _ _ _ _ _ Shared03.fact79 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1598 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1597 Shared03.fact81 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1599 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1598 Shared02.fact6 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1600 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic60 _ _ _ fact1599 Shared03.fact368 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1601 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic122 _ _ _ Shared03.fact95 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1602 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ fact1601 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic38 _ _ _ fact1602 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1604 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact580 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1605 : ¬(Finite (sp25)) :=
  propLogic33 _ _ _ Shared03.fact378 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1606 : Countable (OnePoint ℕ) :=
  propLogic66 _ _ Shared03.fact88 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact1607 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1606 Shared03.fact88 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1608 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1607 Shared02.fact15 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1609 : Countable (sp25) :=
  propLogic60 _ _ _ fact1608 Shared03.fact574 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1610 : ¬(FirstCountableTopology (sp25)) :=
  propLogic33 _ _ _ Shared03.fact358 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1611 : ¬(SecondCountableTopology (sp25)) :=
  propLogic33 _ _ _ Shared03.fact386 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1612 : ¬(BaireSpace (sp25)) :=
  propLogic33 _ _ _ Shared03.fact364 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1613 : T0Space (OnePoint ℕ) :=
  propLogic66 _ _ Shared03.fact98 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact1614 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1613 Shared03.fact98 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1615 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1614 Shared02.fact19 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1616 : T0Space (sp25) :=
  propLogic60 _ _ _ fact1615 Shared03.fact393 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic38 _ _ _ fact1567 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1618 : ¬(T1Space (sp45)) :=
  propLogic38 _ _ _ fact1569 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1620 : ¬(T2Space (sp45)) :=
  propLogic33 _ _ _ Shared03.fact726 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1621 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic38 _ _ _ fact1573 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact452 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact453 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic33 _ _ _ Shared03.fact447 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact506 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact455 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact454 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic60 _ _ _ fact1587 Shared03.fact701 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1629 : ¬(CompactSpace (sp45)) :=
  propLogic38 _ _ _ fact1590 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1630 : LocallyCompactSpace (sp45) :=
  propLogic60 _ _ _ fact1593 Shared03.fact700 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1631 : ¬(PrespectralSpace (sp45)) :=
  propLogic38 _ _ _ fact1595 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic60 _ _ _ fact1599 Shared03.fact464 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic38 _ _ _ fact1602 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact730 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1635 : ¬(Finite (sp45)) :=
  propLogic33 _ _ _ Shared03.fact488 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1636 : Countable (sp45) :=
  propLogic60 _ _ _ fact1608 Shared03.fact684 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1637 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3415 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3414 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic102 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact88 Shared03.fact72 h3415
    exact h3414
private theorem fact1638 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic66 _ _ Shared03.fact90 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1639 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3418 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3413 : FirstCountableTopology (OnePoint ℕ) := propLogic8 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1637 fact1638 h3418
    exact h3413
private theorem fact1640 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1639 Shared03.fact94 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1641 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1640 Shared02.fact24 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1642 : FirstCountableTopology (sp45) :=
  propLogic60 _ _ _ fact1641 Shared03.fact494 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1643 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic103 _ _ _ _ _ _ _ _ Shared03.fact72 Shared03.fact88 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1644 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2 _ _ fact1643 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1645 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1644 Shared03.fact93 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1646 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1645 Shared02.fact23 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1647 : SecondCountableTopology (sp45) :=
  propLogic60 _ _ _ fact1646 Shared03.fact493 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1648 : ¬(BaireSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact687 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1649 : T0Space (sp45) :=
  propLogic60 _ _ _ fact1615 Shared03.fact517 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1650 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact36 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1651 : ¬(T1Space (sp31)) :=
  propLogic49 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1652 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1653 : ¬(T2Space (sp31)) :=
  propLogic49 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1654 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact18 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1655 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1656 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact34 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1657 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic49 _ _ _ Shared02.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1658 : T1Space (OnePoint ℕ) :=
  propLogic66 _ _ Shared03.fact91 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1659 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1658 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1660 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic78 _ _ Shared03.fact83 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1661 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic22 _ _ _ fact1658 fact1660 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1662 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic12 _ _ _ fact1659 fact1661 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1663 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ fact1662 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1664 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic52 _ _ _ fact1663 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1665 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1666 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic12 _ _ _ fact1659 fact1661 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1667 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic123 _ _ _ fact1666 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1668 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic52 _ _ _ fact1667 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1669 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic59 _ _ _ Shared02.fact14 fact1586 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1670 : ¬(CompactSpace (sp31)) :=
  propLogic52 _ _ _ fact1589 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1671 : LocallyCompactSpace (sp31) :=
  propLogic59 _ _ _ Shared02.fact28 fact1592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1672 : ¬(PrespectralSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact10 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1673 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic59 _ _ _ Shared02.fact7 fact1598 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1675 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic49 _ _ _ Shared02.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1676 : ¬(Finite (sp31)) :=
  propLogic49 _ _ _ Shared02.fact22 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1677 : Countable (sp31) :=
  propLogic59 _ _ _ Shared02.fact16 fact1607 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1678 : FirstCountableTopology (sp31) :=
  propLogic59 _ _ _ Shared02.fact25 fact1640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1679 : SecondCountableTopology (sp31) :=
  propLogic59 _ _ _ Shared02.fact31 fact1645 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1680 : BaireSpace (OnePoint ℕ) :=
  propLogic91 _ _ Shared03.fact77 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1681 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic121 _ _ _ fact1680 Shared03.fact77 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1682 : BaireSpace (sp31) :=
  propLogic59 _ _ _ Shared02.fact5 fact1681 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1683 : T0Space (sp31) :=
  propLogic59 _ _ _ Shared02.fact37 fact1614 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1684 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact36 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1685 : ¬(T1Space (sp36)) :=
  propLogic49 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1686 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1687 : ¬(T2Space (sp36)) :=
  propLogic49 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1688 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact18 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1689 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1690 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact34 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1691 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic49 _ _ _ Shared02.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1692 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic52 _ _ _ fact1662 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1693 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1694 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic52 _ _ _ fact1666 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1695 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic59 _ _ _ Shared02.fact14 fact1585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1696 : CompactSpace (sp36) :=
  propLogic59 _ _ _ Shared02.fact9 fact1582 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1697 : LocallyCompactSpace (sp36) :=
  propLogic59 _ _ _ Shared02.fact28 fact1584 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1698 : ¬(PrespectralSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact10 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1699 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic59 _ _ _ Shared02.fact7 fact1597 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1700 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact30 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1701 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic49 _ _ _ Shared02.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1702 : ¬(Finite (sp36)) :=
  propLogic49 _ _ _ Shared02.fact22 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1703 : Countable (sp36) :=
  propLogic59 _ _ _ Shared02.fact16 fact1606 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1704 : FirstCountableTopology (sp36) :=
  propLogic59 _ _ _ Shared02.fact25 fact1639 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1705 : SecondCountableTopology (sp36) :=
  propLogic59 _ _ _ Shared02.fact31 fact1644 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1706 : BaireSpace (sp36) :=
  propLogic59 _ _ _ Shared02.fact5 fact1680 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1707 : T0Space (sp36) :=
  propLogic59 _ _ _ Shared02.fact37 fact1613 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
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
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact48, fact76, Shared02.fact559, Shared02.fact570, Shared02.fact555, Shared02.fact571, Shared02.fact566, Shared02.fact526, Shared02.fact562, Shared02.fact527, Shared02.fact540, Shared02.fact549, Shared02.fact543, Shared02.fact560, Shared02.fact546, Shared02.fact541, Shared02.fact561, Shared02.fact572, Shared02.fact556, Shared02.fact550, Shared02.fact558, Shared02.fact564, Shared02.fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true fact48) (dec_true fact76) (dec_false Shared02.fact559) (dec_false Shared02.fact570) (dec_true Shared02.fact555) (dec_true Shared02.fact571) (dec_true Shared02.fact566) (dec_false Shared02.fact526) (dec_false Shared02.fact562) (dec_false Shared02.fact527) (dec_false Shared02.fact540) (dec_false Shared02.fact549) (dec_true Shared02.fact543) (dec_false Shared02.fact560) (dec_false Shared02.fact546) (dec_false Shared02.fact541) (dec_false Shared02.fact561) (dec_false Shared02.fact572) (dec_false Shared02.fact556) (dec_false Shared02.fact550) (dec_false Shared02.fact558) (dec_false Shared02.fact564) (dec_false Shared02.fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact569, realises23⟩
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
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact115, fact116, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact115) (dec_true fact116) (dec_true fact118) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact139, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact163, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact187, realises80⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact211, realises147⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact212, fact213, fact214, fact215, fact217, fact220, fact221, fact222, fact225, fact227, fact229, fact231, fact233, fact235, fact237, fact239, fact241, fact242, fact243, fact245, fact247, fact249, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact217) (dec_true fact220) (dec_true fact221) (dec_false fact222) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_false fact231) (dec_true fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact245) (dec_false fact247) (dec_false fact249) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact253, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact254, fact255, fact256, fact257, fact216, fact219, fact218, fact258, fact224, fact226, fact228, fact230, fact232, fact234, fact236, fact238, fact240, fact259, fact260, fact244, fact246, fact248, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact216) (dec_true fact219) (dec_true fact218) (dec_false fact258) (dec_false fact224) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_true fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact259) (dec_false fact260) (dec_true fact244) (dec_false fact246) (dec_false fact248) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact252, realises152⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact77, fact79, fact81, fact83, fact85, fact87, fact89, fact261, fact262, fact263, fact264, fact95, fact265, fact98, fact266, fact101, fact267, fact268, fact269, fact270, fact107, fact109, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact77) (dec_true fact79) (dec_false fact81) (dec_false fact83) (dec_true fact85) (dec_true fact87) (dec_false fact89) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact95) (dec_false fact265) (dec_false fact98) (dec_false fact266) (dec_true fact101) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact107) (dec_false fact109) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact113, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact279, fact281, fact284, fact285, fact289, fact290, fact291, fact293, fact294, fact298, fact299, fact303, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_true fact277) (dec_false fact279) (dec_false fact281) (dec_false fact284) (dec_false fact285) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact293) (dec_true fact294) (dec_false fact298) (dec_false fact299) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact308, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact332, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact356, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact358, fact360, fact361, fact362, fact364, fact366, fact368, fact370, fact372, fact374, fact376, fact378, fact379, fact381, fact383, fact385, fact387, fact388, fact390, fact392, fact394, fact396, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact358) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact364) (dec_false fact366) (dec_false fact368) (dec_false fact370) (dec_false fact372) (dec_false fact374) (dec_false fact376) (dec_false fact378) (dec_true fact379) (dec_false fact381) (dec_false fact383) (dec_true fact385) (dec_false fact387) (dec_false fact388) (dec_false fact390) (dec_true fact392) (dec_false fact394) (dec_false fact396) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact400, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact357, fact401, fact402, fact403, fact363, fact365, fact367, fact369, fact371, fact373, fact375, fact377, fact404, fact380, fact382, fact384, fact386, fact405, fact389, fact391, fact393, fact395, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact357) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_true fact363) (dec_false fact365) (dec_false fact367) (dec_false fact369) (dec_false fact371) (dec_false fact373) (dec_false fact375) (dec_false fact377) (dec_true fact404) (dec_false fact380) (dec_false fact382) (dec_true fact384) (dec_false fact386) (dec_false fact405) (dec_false fact389) (dec_true fact391) (dec_false fact393) (dec_false fact395) (dec_false fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact399, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact429, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact453, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_true fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact477, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared03.fact351, Shared03.fact343, fact117, Shared03.fact355, Shared03.fact344, Shared03.fact356, Shared03.fact341, Shared03.fact319, Shared03.fact352, Shared03.fact323, Shared03.fact322, Shared03.fact342, Shared03.fact336, Shared03.fact337, Shared03.fact338, Shared03.fact335, Shared03.fact350, Shared03.fact357, Shared03.fact347, Shared03.fact320, Shared03.fact318, Shared03.fact321, Shared03.fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared03.fact351) (dec_true Shared03.fact343) (dec_true fact117) (dec_false Shared03.fact355) (dec_true Shared03.fact344) (dec_true Shared03.fact356) (dec_true Shared03.fact341) (dec_false Shared03.fact319) (dec_false Shared03.fact352) (dec_false Shared03.fact323) (dec_false Shared03.fact322) (dec_false Shared03.fact342) (dec_true Shared03.fact336) (dec_false Shared03.fact337) (dec_false Shared03.fact338) (dec_true Shared03.fact335) (dec_false Shared03.fact350) (dec_false Shared03.fact357) (dec_false Shared03.fact347) (dec_true Shared03.fact320) (dec_false Shared03.fact318) (dec_false Shared03.fact321) (dec_false Shared03.fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared03.fact354, realises192⟩
-- 00000000000111111000100: sum(nat-top-scott, product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness315 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact478, fact479, fact480, fact481, fact486, fact488, fact490, fact491, fact493, fact495, fact497, fact502, fact506, fact508, fact511, fact514, fact515, fact516, fact517, fact520, fact523, fact527, fact529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises315 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  Core.mk_realises 1177600 (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_true fact502) (dec_true fact506) (dec_true fact508) (dec_true fact511) (dec_true fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact520) (dec_true fact523) (dec_false fact527) (dec_false fact529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact531, realises315⟩
-- 10000000000111111000100: product(cofinite-naturals, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness316 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact533, fact535, fact536, fact537, fact485, fact487, fact489, fact538, fact492, fact494, fact496, fact501, fact505, fact507, fact510, fact513, fact512, fact539, fact540, fact519, fact522, fact526, fact528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises316 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  Core.mk_realises 1177601 (dec_true fact533) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact538) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_true fact501) (dec_true fact505) (dec_true fact507) (dec_true fact510) (dec_true fact513) (dec_true fact512) (dec_false fact539) (dec_false fact540) (dec_false fact519) (dec_true fact522) (dec_false fact526) (dec_false fact528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact530, realises316⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact550, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact568, fact570, fact571, fact572, fact574, fact576, fact578, fact579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact550) (dec_true fact553) (dec_false fact555) (dec_false fact557) (dec_true fact559) (dec_true fact561) (dec_true fact563) (dec_true fact565) (dec_true fact568) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact574) (dec_true fact576) (dec_false fact578) (dec_false fact579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact581, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact582, fact583, fact584, fact585, fact587, fact589, fact591, fact592, fact594, fact597, fact600, fact602, fact604, fact606, fact608, fact610, fact612, fact613, fact614, fact616, fact618, fact620, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact592) (dec_true fact594) (dec_true fact597) (dec_true fact600) (dec_true fact602) (dec_true fact604) (dec_true fact606) (dec_true fact608) (dec_true fact610) (dec_true fact612) (dec_false fact613) (dec_false fact614) (dec_false fact616) (dec_true fact618) (dec_false fact620) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact624, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact625, fact626, fact627, fact628, fact586, fact588, fact590, fact629, fact593, fact596, fact599, fact601, fact603, fact605, fact607, fact609, fact611, fact630, fact631, fact615, fact617, fact619, fact621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_true fact629) (dec_true fact593) (dec_true fact596) (dec_true fact599) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_true fact607) (dec_true fact609) (dec_true fact611) (dec_false fact630) (dec_false fact631) (dec_false fact615) (dec_true fact617) (dec_false fact619) (dec_false fact621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact623, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact633, fact634, fact635, fact636, fact638, fact640, fact642, fact644, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact659, fact660, fact661, fact662, fact664, fact666, fact668, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_false fact642) (dec_false fact644) (dec_true fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_false fact654) (dec_false fact656) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact664) (dec_false fact666) (dec_false fact668) (dec_true fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact673, realises510⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact697, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact699, fact702, fact703, fact704, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact714, fact716, fact718, fact720, fact722, fact724, fact725, fact726, fact727, fact728, fact729, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact699) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact714) (dec_true fact716) (dec_false fact718) (dec_false fact720) (dec_false fact722) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact733, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact735, fact737, fact738, fact739, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact749, fact751, fact753, fact755, fact757, fact759, fact760, fact761, fact762, fact763, fact764, fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact735) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact749) (dec_true fact751) (dec_false fact753) (dec_false fact755) (dec_false fact757) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact768, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact769, fact770, fact772, fact774, fact775, fact778, fact779, fact781, fact783, fact785, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact795, fact797, fact799, fact801, fact803, fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact769) (dec_false fact770) (dec_false fact772) (dec_false fact774) (dec_true fact775) (dec_true fact778) (dec_true fact779) (dec_false fact781) (dec_false fact783) (dec_false fact785) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact795) (dec_false fact797) (dec_false fact799) (dec_false fact801) (dec_false fact803) (dec_true fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact805, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact734, fact736, fact771, fact773, fact740, fact777, fact776, fact780, fact782, fact784, fact786, fact748, fact750, fact752, fact754, fact756, fact758, fact794, fact796, fact798, fact800, fact802, fact765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact734) (dec_true fact736) (dec_false fact771) (dec_false fact773) (dec_true fact740) (dec_true fact777) (dec_true fact776) (dec_false fact780) (dec_false fact782) (dec_false fact784) (dec_false fact786) (dec_false fact748) (dec_true fact750) (dec_false fact752) (dec_false fact754) (dec_false fact756) (dec_false fact758) (dec_false fact794) (dec_false fact796) (dec_false fact798) (dec_false fact800) (dec_false fact802) (dec_true fact765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact767, realises522⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact806, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact806) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact831, realises523⟩
-- 00000000101101000000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness537 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises537 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  Core.mk_realises 4205824 (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_true fact842) (dec_true fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow537 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact855, realises537⟩
-- 00001110101101000000001: sum(discrete-reals, sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness538 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact857, fact859, fact861, fact863, fact865, fact867, fact869, fact871, fact873, fact875, fact877, fact879, fact880, fact882, fact884, fact886, fact887, fact889, fact890, fact891, fact893, fact894, fact896⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises538 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  Core.mk_realises 4205936 (dec_false fact857) (dec_false fact859) (dec_false fact861) (dec_false fact863) (dec_true fact865) (dec_true fact867) (dec_true fact869) (dec_false fact871) (dec_true fact873) (dec_false fact875) (dec_true fact877) (dec_true fact879) (dec_false fact880) (dec_true fact882) (dec_false fact884) (dec_false fact886) (dec_false fact887) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact893) (dec_false fact894) (dec_true fact896)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow538 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact898, realises538⟩
-- 00000000101111000000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness550 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises550 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  Core.mk_realises 4209920 (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_false fact908) (dec_true fact909) (dec_true fact910) (dec_true fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow550 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact922, realises550⟩
-- 00001110101111000000001: sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness551 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact856, fact858, fact860, fact862, fact864, fact866, fact868, fact870, fact872, fact874, fact876, fact878, fact923, fact881, fact883, fact885, fact924, fact888, fact925, fact926, fact892, fact927, fact895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises551 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  Core.mk_realises 4210032 (dec_false fact856) (dec_false fact858) (dec_false fact860) (dec_false fact862) (dec_true fact864) (dec_true fact866) (dec_true fact868) (dec_false fact870) (dec_true fact872) (dec_false fact874) (dec_true fact876) (dec_true fact878) (dec_true fact923) (dec_true fact881) (dec_false fact883) (dec_false fact885) (dec_false fact924) (dec_false fact888) (dec_false fact925) (dec_false fact926) (dec_false fact892) (dec_false fact927) (dec_true fact895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow551 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact897, realises551⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact928) (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_true fact933) (dec_true fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact951, realises589⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact632, fact952, fact953, fact954, fact637, fact639, fact641, fact643, fact645, fact647, fact649, fact651, fact653, fact655, fact657, fact955, fact956, fact957, fact958, fact663, fact665, fact667, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false fact632) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_false fact643) (dec_true fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_false fact653) (dec_false fact655) (dec_false fact657) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact663) (dec_false fact665) (dec_false fact667) (dec_true fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact672, realises592⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact982, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact983) (dec_true fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1006, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_true fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1030, realises602⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1054, realises604⟩
-- 00000000100010010000001: open-extension(sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness606 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1055, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises606 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  Core.mk_realises 4231424 (dec_false fact1055) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow606 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1079, realises606⟩
-- 00000000101101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness620 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises620 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  Core.mk_realises 4238592 (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_true fact1090) (dec_true fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_true fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow620 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1103, realises620⟩
-- 00000000101111010000001: sum(unit-interval-scott, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness633 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises633 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  Core.mk_realises 4242688 (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116) (dec_true fact1117) (dec_false fact1118) (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow633 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1127, realises633⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1151, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1152, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1152) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1176, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1177, fact1178, fact1179, fact1180, fact1181, fact1184, fact1185, fact1186, fact1188, fact1190, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1202, fact1204, fact1206, fact1207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_true fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1188) (dec_false fact1190) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1202) (dec_false fact1204) (dec_false fact1206) (dec_true fact1207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1208, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact698, fact701, fact1209, fact1210, fact705, fact1183, fact1182, fact1211, fact1187, fact1189, fact1191, fact713, fact715, fact717, fact719, fact721, fact723, fact1212, fact1213, fact1201, fact1203, fact1205, fact730⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact698) (dec_false fact701) (dec_false fact1209) (dec_false fact1210) (dec_true fact705) (dec_true fact1183) (dec_true fact1182) (dec_false fact1211) (dec_false fact1187) (dec_false fact1189) (dec_false fact1191) (dec_false fact713) (dec_true fact715) (dec_false fact717) (dec_false fact719) (dec_false fact721) (dec_false fact723) (dec_false fact1212) (dec_false fact1213) (dec_true fact1201) (dec_false fact1203) (dec_false fact1205) (dec_true fact730)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact732, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1237, realises692⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1261, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1285, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_true fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1309, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared03.fact312, Shared03.fact302, Shared03.fact308, Shared03.fact315, Shared03.fact303, Shared03.fact316, Shared03.fact311, fact278, fact280, fact283, fact282, fact288, Shared03.fact293, fact287, fact292, Shared03.fact292, fact297, Shared03.fact317, fact302, Shared03.fact301, Shared03.fact307, Shared03.fact310, Shared03.fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared03.fact312) (dec_true Shared03.fact302) (dec_false Shared03.fact308) (dec_false Shared03.fact315) (dec_true Shared03.fact303) (dec_true Shared03.fact316) (dec_true Shared03.fact311) (dec_false fact278) (dec_false fact280) (dec_false fact283) (dec_false fact282) (dec_false fact288) (dec_true Shared03.fact293) (dec_false fact287) (dec_false fact292) (dec_true Shared03.fact292) (dec_false fact297) (dec_false Shared03.fact317) (dec_false fact302) (dec_true Shared03.fact301) (dec_false Shared03.fact307) (dec_false Shared03.fact310) (dec_true Shared03.fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared03.fact314, realises724⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1311, fact1313, fact1317, fact1320, fact1322, fact1325, fact1328, fact1330, fact1332, fact1334, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1347, fact1351, fact1353, fact1355, fact1357, fact1359, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1311) (dec_false fact1313) (dec_false fact1317) (dec_false fact1320) (dec_false fact1322) (dec_false fact1325) (dec_false fact1328) (dec_false fact1330) (dec_true fact1332) (dec_false fact1334) (dec_false fact1335) (dec_true fact1337) (dec_true fact1339) (dec_true fact1341) (dec_false fact1343) (dec_false fact1345) (dec_false fact1347) (dec_false fact1351) (dec_false fact1353) (dec_false fact1355) (dec_true fact1357) (dec_false fact1359) (dec_true fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1363, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1310, fact1312, fact1316, fact1319, fact1321, fact1324, fact1327, fact1329, fact1331, fact1333, fact1364, fact1336, fact1338, fact1340, fact1342, fact1344, fact1346, fact1350, fact1352, fact1354, fact1356, fact1358, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1310) (dec_false fact1312) (dec_false fact1316) (dec_false fact1319) (dec_false fact1321) (dec_false fact1324) (dec_false fact1327) (dec_false fact1329) (dec_true fact1331) (dec_false fact1333) (dec_true fact1364) (dec_true fact1336) (dec_true fact1338) (dec_true fact1340) (dec_false fact1342) (dec_false fact1344) (dec_false fact1346) (dec_false fact1350) (dec_false fact1352) (dec_false fact1354) (dec_true fact1356) (dec_false fact1358) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1362, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1365, fact1366, fact1367, fact1368, fact1370, fact1372, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1370) (dec_false fact1372) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1392, realises802⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_false fact1414) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1416, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_false fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1440, realises808⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1441, fact1443, fact1445, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1462, fact1464, fact1465, fact1466, fact1467, fact1468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1441) (dec_false fact1443) (dec_false fact1445) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_true fact1456) (dec_true fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1462) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466) (dec_false fact1467) (dec_true fact1468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1469, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_true fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_false fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1493, realises847⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_true fact1516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1517, realises873⟩
-- 10000000000111111000101: closed-extension(product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness878 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1518, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises878 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  Core.mk_realises 5371905 (dec_true fact1518) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow878 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1542, realises878⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact541, fact1442, fact1444, fact1446, fact1369, fact1371, fact1373, fact549, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact567, fact569, fact1461, fact1463, fact573, fact575, fact577, fact1390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact541) (dec_false fact1442) (dec_false fact1444) (dec_false fact1446) (dec_false fact1369) (dec_false fact1371) (dec_false fact1373) (dec_false fact549) (dec_true fact552) (dec_false fact554) (dec_false fact556) (dec_true fact558) (dec_true fact560) (dec_true fact562) (dec_true fact564) (dec_true fact567) (dec_true fact569) (dec_false fact1461) (dec_false fact1463) (dec_false fact573) (dec_true fact575) (dec_false fact577) (dec_true fact1390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact580, realises879⟩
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
-- 10000001111111111000101: omega-one-two-copies-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness883 : (TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := ⟨fact532, fact534, fact1315, fact1318, fact482, fact1323, fact1326, fact498, fact551, fact595, fact598, fact500, fact504, fact499, fact509, fact566, fact503, fact1349, fact1314, fact518, fact521, fact525, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises883 : Core.studyRow (TopologyByExample.OmegaOneTwoCopiesAlexSpace) = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  Core.mk_realises 5373825 (dec_true fact532) (dec_false fact534) (dec_false fact1315) (dec_false fact1318) (dec_false fact482) (dec_false fact1323) (dec_false fact1326) (dec_true fact498) (dec_true fact551) (dec_true fact595) (dec_true fact598) (dec_true fact500) (dec_true fact504) (dec_true fact499) (dec_true fact509) (dec_true fact566) (dec_true fact503) (dec_false fact1349) (dec_false fact1314) (dec_false fact518) (dec_true fact521) (dec_false fact525) (dec_true fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow883 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneTwoCopiesAlexSpace), inferInstance, fact524, realises883⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1568, fact1570, fact1571, fact1572, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1588, fact1591, fact1594, fact1596, fact1600, fact1603, fact1604, fact1605, fact1609, fact1610, fact1611, fact1612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false fact1568) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1588) (dec_false fact1591) (dec_true fact1594) (dec_false fact1596) (dec_true fact1600) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1616, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1642, fact1647, fact1648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630) (dec_false fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1642) (dec_true fact1647) (dec_false fact1648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1649, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1664, fact1665, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1664) (dec_false fact1665) (dec_false fact1668) (dec_true fact1669) (dec_false fact1670) (dec_true fact1671) (dec_false fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1683, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_true fact1695) (dec_true fact1696) (dec_true fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1707, realises1132⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
